@isTest
global class IntegrationServiceMock implements HttpCalloutMock {
    global HttpResponse respond(HttpRequest req) {
        HttpResponse res = new HttpResponse();
        res.setStatusCode(200);

        // Mock JSON Response
        Map<String, Object> data = new Map<String, Object>{
            'status'   => 'SUCCESS',
            'message'  => 'Data received successfully',
            'recordId' => '001XYZMOCK'
        };

        res.setBody(JSON.serialize(data));
        return res;
    }
}
