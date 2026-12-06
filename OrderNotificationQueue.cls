
public class OrderNotificationQueue implements Queueable, Database.AllowsCallouts {

    private Id notificationId;
    private static final Integer MAX_RETRIES = 5;

    public OrderNotificationQueue(Id notificationId) {
        this.notificationId = notificationId;
    }

    public void execute(QueueableContext context) {

        Order_Notification__c notification = [
            SELECT Id, Status__c, Retry_Count__c, Next_Retry__c,
                   Payload__c, Idempotency_Key__c
            FROM Order_Notification__c
            WHERE Id = :notificationId
            LIMIT 1
        ];

        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:Logistics_API');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json');

        if (notification.Idempotency_Key__c != null) {
            request.setHeader(
                'Idempotency-Key',
                notification.Idempotency_Key__c
            );
        }

        request.setBody(notification.Payload__c);

        Integer retryCount = notification.Retry_Count__c == null
            ? 0
            : Integer.valueOf(notification.Retry_Count__c);

        try {
            HttpResponse response = new Http().send(request);
            notification.External_Response__c = response.getBody();

            if (response.getStatusCode() >= 200 &&
                response.getStatusCode() < 300) {

                notification.Status__c = 'Sent';
                notification.Next_Retry__c = null;
                notification.Last_Error__c = null;

            } else {
                retryCount++;
                notification.Retry_Count__c = retryCount;
                notification.Last_Error__c =
                    'HTTP ' + response.getStatusCode();

                if (retryCount >= MAX_RETRIES) {
                    notification.Status__c = 'Failed';
                    notification.Next_Retry__c = null;
                } else {
                    notification.Status__c = 'Retry';
                    notification.Next_Retry__c =
                        System.now().addMinutes(5 * retryCount);
                }
            }

        } catch (Exception e) {
            retryCount++;
            notification.Retry_Count__c = retryCount;
            notification.Last_Error__c = e.getMessage();

            if (retryCount >= MAX_RETRIES) {
                notification.Status__c = 'Failed';
                notification.Next_Retry__c = null;
            } else {
                notification.Status__c = 'Retry';
                notification.Next_Retry__c =
                    System.now().addMinutes(5 * retryCount);
            }
        }

        update notification;
    }
}
