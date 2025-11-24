public with sharing class IntegrationService {

    // Perform GET Request
    public static API_Response__c doGetCallout() {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('callout:MockAPI/getData');
        req.setMethod('GET');
        req.setHeader('Content-Type', 'application/json');

        Http httpObj = new Http();
        HttpResponse res = httpObj.send(req);

        return handleResponse(res);
    }

    // Perform POST Request
    public static API_Response__c doPostCallout(String sampleText) {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('callout:MockAPI/postData');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');

        // Request Body
        Map<String, Object> body = new Map<String, Object>{
            'message' => sampleText,
            'source'  => 'Salesforce'
        };
        req.setBody(JSON.serialize(body));

        Http httpObj = new Http();
        HttpResponse res = httpObj.send(req);

        return handleResponse(res);
    }

    // Parse and save response
    private static API_Response__c handleResponse(HttpResponse res) {
        if (res == null || res.getStatusCode() != 200) {
            API_Response__c errorResp = new API_Response__c(
                Status__c = 'ERROR',
                Message__c = (res != null ? res.getBody() : 'Null Response')
            );
            insert errorResp;
            return errorResp;
        }

        // Parse JSON
        Map<String, Object> jsonMap = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());

        API_Response__c resp = new API_Response__c(
            Status__c = (String) jsonMap.get('status'),
            Message__c = (String) jsonMap.get('message'),
            RecordId__c = (String) jsonMap.get('recordId')
        );

        insert resp;
        return resp;
    }
}
