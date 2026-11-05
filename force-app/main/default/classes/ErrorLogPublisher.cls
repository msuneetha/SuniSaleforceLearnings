public class ErrorLogPublisher {
    
    public static void logError(String source, Id recordId, String message, String stackTrace, String severity)
    {
        Account_Platform_Event__e error = new Account_Platform_Event__e(
        Source__c = source,
        Error_Message__c = message,
        Error_StackTrace__c = stackTrace,
        Error_Record_ID__c = recordId,
        Severity__c = severity,
        UserId__c = UserInfo.getUserId()
        );
        //publish the error event
        Database.SaveResult result = EventBus.publish(error);
        if(!result.isSuccess())
        {
            System.debug(LoggingLevel.ERROR, 'Error happened in publishing the event' + result.getErrors()[0].getMessage());
        }
    }

}