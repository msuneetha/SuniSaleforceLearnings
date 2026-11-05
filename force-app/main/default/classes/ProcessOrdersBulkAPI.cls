public class ProcessOrdersBulkAPI implements Database.Batchable<sObject>
{
    public Database.QueryLocator start(Database.BatchableContext bc)
    {
        //String sql = [SELECT ID, Order_ID__c,Order_Status__c, Order_Date__c, Description__c FROM ORDER_STAGING__c];
        return Database.getQueryLocator([SELECT ID, Order_ID__c,Order_Status__c, Order_Date__c, Description__c, Account__c, Contract__c FROM ORDER_STAGING__c]);
    }
	public void execute(Database.BatchableContext bc, List<ORDER_STAGING__c> stagingOrders)
    {
        List<Order> orders = new List<Order>();
        System.debug('inside execute'+ stagingOrders);
        for(ORDER_STAGING__c stagingOrder :stagingOrders)
        {
            Order ord = new Order();
            ord.Order_External_ID__c = stagingOrder.Order_ID__c;
            ord.Status = stagingOrder.Order_Status__c;
            ord.Description = stagingOrder.Description__c;
            ord.EffectiveDate = stagingOrder.Order_Date__c;
            ord.AccountId = stagingOrder.Account__c;
            ord.ContractId = stagingOrder.Contract__c;
            orders.add(ord);
        }
        try{
            System.debug('in upsert of list' + orders);
             List<Database.UpsertResult> res =  Database.upsert(orders, Order.Fields.Order_External_ID__c, false) ;
             List<Error_Log__c> errors = new List<Error_Log__c>();
             
             for(Database.UpsertResult result : res)
             {
             if(!result.isSuccess())
             {
                System.debug('Failed to upsert the data,so appending the error message ahe Timestamp in the staging table');
                Database.Error[] errMessList = result.getErrors();
                Error_Log__c err = new Error_Log__c();
                for(Database.Error errMessage: errMessList)
                {
                    err.Error_Message__c = errMessage.getMessage();
                }
                err.Order_External_ID__c = result.getId();
                errors.add(err);
                
             }
            }
            insert errors;
             
        }catch(Exception ex)
        {
            System.debug('There is some exception in the process');
        }
    }
    public void finish(Database.BatchableContext bc)
    {
        System.debug('I m in finish');
    }
}