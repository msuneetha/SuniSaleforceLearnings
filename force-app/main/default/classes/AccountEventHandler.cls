public class AccountEventHandler {
    public static void handleAccount(String inputName)
    {
        Account acc = new Account(name=inputName);
        try{
            insert acc;
            
        }catch(Exception ex){            
            ErrorLogPublisher.logError('AccountEventHandler', null , ex.getMessage(), ex.getStackTraceString(), 'ERROR');
        }
    }

}