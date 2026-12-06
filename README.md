# Salesforce Order Notification Automation & Retry Management

## Project Overview

The **Order Notification Automation & Retry Management** project is developed using Salesforce to automate order notification processing, track delivery status, and handle failed external API requests through retry mechanisms.

The solution uses Salesforce Apex, Queueable Apex, Scheduled Apex, Named Credentials, Reports, and Dashboards to improve notification reliability and monitoring.

## Problem Statement

Manual order notification processing can lead to delayed updates, failed integrations, and difficulty tracking delivery status. This project provides an automated Salesforce-based solution to process notifications, manage failures, retry unsuccessful requests, and monitor notification activity.

## Objectives

- Automate order notification processing.
- Integrate Salesforce with an external endpoint.
- Track notification delivery status.
- Implement retry management for failed callouts.
- Schedule retry processing.
- Monitor notification activity using reports and dashboards.

## Technologies Used

- Salesforce Developer Edition
- Apex
- Queueable Apex
- Scheduled Apex
- HTTP Callouts
- Named Credentials
- Salesforce Reports
- Salesforce Dashboards
- GitHub

## Features

- Automated notification processing
- External API integration using Named Credentials
- HTTP callout handling
- Idempotency key support
- Retry count tracking
- Retry scheduling
- Failure status management
- Notification monitoring dashboard
- Reports for notification status and retry activity

## Architecture

1. An order notification record is created in Salesforce.
2. Queueable Apex processes the notification.
3. An HTTP callout sends the payload to the external endpoint.
4. Successful requests are marked as Sent.
5. Failed requests are tracked and scheduled for retry.
6. Scheduled Apex checks eligible notifications.
7. Reports and dashboards provide monitoring and visibility.

## Apex Components

### OrderNotificationQueue
Processes notification records and performs external HTTP callouts. Updates notification status and retry details.

### OrderNotificationQueueTest
Contains Apex unit tests for notification processing.

### RetryOrderNotifications
Scheduled Apex class that identifies notifications eligible for retry and queues them for processing.

## Salesforce Configuration

- Custom object: `Order_Notification__c`
- Named Credential: `Logistics_API`
- Notification status and retry fields
- Scheduled Apex job
- Reports and dashboard

## Testing

The project includes Apex unit testing for Queueable notification processing.

Additional validation includes:
- Notification status updates
- Retry count handling
- Scheduled retry execution
- External endpoint response handling

## Monitoring

The Salesforce dashboard provides visibility into notification records, statuses, and retry information through reports.

## Repository Structure

```text
Order-Notification-Automation/
│
├── OrderNotificationQueue.cls
├── OrderNotificationQueue.cls-meta.xml
├── OrderNotificationQueueTest.cls
├── OrderNotificationQueueTest.cls-meta.xml
├── RetryOrderNotifications.cls
└── RetryOrderNotifications.cls-meta.xml
```

## Future Enhancements

- Add comprehensive retry and failure test coverage.
- Improve API response and exception logging.
- Add notification performance metrics.
- Extend dashboard reporting.
- Implement advanced retry policies.

## Author

**Keerthi Lavanuri**

Salesforce Developer | Project Portfolio

## Disclaimer

This project is developed for educational and demonstration purposes. External API behavior depends on the configured endpoint and its availability.

DEMO LINK :-https://drive.google.com/file/d/1EQE_39guAcMmqw8VLyeMsKQPxAPyweDo/view?usp=drivesdk




FILE LINK :-https://docs.google.com/document/d/1SwTvU-w-DL6iQYpcZNrAqZjLGDG5kmdv/edit?usp=drivesdk&ouid=109378813322081852742&rtpof=true&sd=true
