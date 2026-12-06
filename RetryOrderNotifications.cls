
global class RetryOrderNotifications implements Schedulable {

    global void execute(SchedulableContext context) {

        List<Order_Notification__c> notifications = [
            SELECT Id
            FROM Order_Notification__c
            WHERE Status__c = 'Retry'
            AND Next_Retry__c <= :System.now()
            LIMIT 100
        ];

        for (Order_Notification__c notification : notifications) {
            System.enqueueJob(
                new OrderNotificationQueue(notification.Id)
            );
        }
    }
}
