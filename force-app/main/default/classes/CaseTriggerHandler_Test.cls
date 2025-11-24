@isTest
private class CaseTriggerHandler_Test {

    @testSetup
    static void setup() {
        Profile p = [SELECT Id FROM Profile LIMIT 1];

        User u = new User(
            FirstName = 'Test',
            LastName  = 'User',
            Email     = 'testuser@test.com',
            Username  = 'testuser' + System.currentTimeMillis() + '@test.com',
            Alias     = 'tusr',
            TimeZoneSidKey = 'Asia/Kolkata',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            ProfileId = p.Id
        );
        insert u;
    }

    @isTest
    static void testHighPriorityCaseTrigger() {
        User u = [SELECT Id FROM User WHERE LastName = 'User' LIMIT 1];

        Integer beforeEmail = Limits.getEmailInvocations();

        Case c = new Case(
            Subject = 'Trigger Test',
            Priority = 'High',
            Status = 'New',
            OwnerId = u.Id
        );

        Test.startTest();
        insert c;
        Test.stopTest();

        // Assert Task Created
        Integer taskCount = [SELECT COUNT() FROM Task WHERE WhatId = :c.Id];
        System.assertEquals(1, taskCount, 'Follow-up Task not created');

        // Assert Email Sent based on governor limit change
        Integer afterEmail = Limits.getEmailInvocations();
        System.assert(afterEmail > beforeEmail, 'Email was not sent');
    }

    @isTest
    static void testNonHighPriorityCaseTrigger() {
        User u = [SELECT Id FROM User WHERE LastName = 'User' LIMIT 1];

        Integer beforeEmail = Limits.getEmailInvocations();

        Case c = new Case(
            Subject = 'Normal Priority',
            Priority = 'Medium',
            Status = 'New',
            OwnerId = u.Id
        );

        Test.startTest();
        insert c;
        Test.stopTest();

        // No Task Expected
        Integer taskCount = [SELECT COUNT() FROM Task WHERE WhatId = :c.Id];
        System.assertEquals(0, taskCount, 'Task should not be created');

        // No Email Expected
        Integer afterEmail = Limits.getEmailInvocations();
        System.assertEquals(beforeEmail, afterEmail, 'Email should not be sent');
    }
}
