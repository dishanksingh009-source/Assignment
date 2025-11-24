@isTest
public class IntegrationServiceTest {

    @isTest
    static void testGetCallout() {
        Test.setMock(HttpCalloutMock.class, new IntegrationServiceMock());

        API_Response__c response = IntegrationService.doGetCallout();

        System.assertEquals('SUCCESS', response.Status__c);
        System.assertEquals('Data received successfully', response.Message__c);
        System.assertEquals('001XYZMOCK', response.RecordId__c);
    }

    @isTest
    static void testPostCallout() {
        Test.setMock(HttpCalloutMock.class, new IntegrationServiceMock());

        API_Response__c response = IntegrationService.doPostCallout('Hello World');

        System.assertEquals('SUCCESS', response.Status__c);
        System.assertEquals('Data received successfully', response.Message__c);
        System.assertEquals('001XYZMOCK', response.RecordId__c);
    }
}
