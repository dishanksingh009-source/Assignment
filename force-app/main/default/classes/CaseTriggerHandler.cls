public class CaseTriggerHandler {

    public static void onAfterInsert(List<Case> newCases) {
        List<Task> taskList = new List<Task>();
        List<Messaging.SingleEmailMessage> emailList = new List<Messaging.SingleEmailMessage>();

        for(Case c : newCases) {
            if(c.Priority == 'High') {

                // Create Follow-up Task
                Task t = new Task();
                t.Subject = 'Follow up on High Priority Case';
                t.WhatId = c.Id;
                t.OwnerId = c.OwnerId;
                t.Status = 'Not Started';
                t.Priority = 'High';
                taskList.add(t);

                // Send Email Notification
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                String emailAddr = c.Owner != null ? c.Owner.Email : null;

                if (emailAddr != null) {
                    mail.toAddresses = new String[]{emailAddr};
                } else {
                    mail.toAddresses = new String[]{'admin@example.com'};
                }

                mail.subject = 'High Priority Case Assigned';
                mail.plainTextBody = 'A high priority case "' + c.CaseNumber + '" has been assigned to you.';
                emailList.add(mail);
            }
        }

        if(!taskList.isEmpty()) {
            insert taskList;
        }
        if(!emailList.isEmpty()) {
            Messaging.sendEmail(emailList);
        }
    }
}
