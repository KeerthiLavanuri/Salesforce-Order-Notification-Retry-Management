
@IsTest
private class OrderNotificationQueueTest {

    private class SuccessMock implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest request) {
            HttpResponse response = new HttpResponse();
            response.setStatusCode(200);
            response.setBody('{"success":true}');
            return response;
        }
    }

    @IsTest
    static void testSuccessfulNotification() {

        Order_Notification__c notification =
            new Order_Notification__c(
                Status__c = 'Pending',
                Retry_Count__c = 0,
                Payload__c = '{"orderId":"TEST-001"}',
                Idempotency_Key__c = 'TEST-KEY-001'
            );

        insert notification;

        Test.setMock(HttpCalloutMock.class, new SuccessMock());

        Test.startTest();
        System.enqueueJob(
            new OrderNotificationQueue(notification.Id)
        );
        Test.stopTest();

        Order_Notification__c result = [
            SELECT Status__c, Retry_Count__c, Last_Error__c
            FROM Order_Notification__c
            WHERE Id = :notification.Id
        ];

        System.assertEquals('Sent', result.Status__c);
        System.assertEquals(0, result.Retry_Count__c);
        System.assertEquals(null, result.Last_Error__c);
    }
}
