public with sharing class ContactTriggerHandler extends AbstractTriggerHandler
{
    //Set<Id> accountIds = new Set<Id>();
    
    protected override void beforeInsert()
    {
        //logic for before insert
    }
    protected override void afterInsert()
    {
        System.debug('inside insert contact');
        insertPrimaryContactForAccount();
        calculateContactsCount();
        
        //logic for after insert
    }
    protected override void beforeUpdate()
    {
        //logic for before update
    }
    protected override void afterUpdate()
    {
        System.debug('inside update contact after update');
        updatePrimaryContactForAccount();
        //updateRollUpSummary();
        
    }
    private void calculateContactsCount()
    {
        Set<Id> accounts = new Set<Id>();
        for(Contact con : (List<Contact>) Trigger.new)
        {
            accounts.add(con.AccountId);
        }
        AccountHandlerService.updateContactCountInAccount(accounts);
    }
    private void insertPrimaryContactForAccount()
    {
        System.debug('inside the insert contact');
        Map<Id, Contact> accountsToProcess = new Map<Id, Contact>();

        for(Contact con : (List<Contact>) Trigger.new)
        {
            if (con != null && con.Is_Primary__c == true)
            {
                accountsToProcess.put((Id) con.AccountId, (Contact) con);
            }
        }
        if(!accountsToProcess.isEmpty())
        {
            System.debug('accounts to be updated' + accountsToProcess);
            AccountHandlerService.updatePrimaryContactsForAccounts(accountsToProcess);
        }
    }
    private void updatePrimaryContactForAccount()
    {
        Map<Id, Contact> accountsToBeProcessed = new Map<Id, Contact>();
        //check old values to absolutely run when needed

        Map<Id, Contact> oldValues = (Map<Id, Contact>) Trigger.oldMap;
        System.debug('inside update updatePrimaryContactForAccount');
        for(Contact con : (List<Contact>) Trigger.new)
        {
            
            Contact oldCon = (oldValues != null) ? oldValues.get(con.Id) : null;
            if(con.Is_Primary__c == true  && (oldCon == null || oldCon.Is_Primary__c == false) ||
               con.Is_Primary__c == false  && (oldCon == null || oldCon.Is_Primary__c == true))               
            {  
                System.debug('inside accounts to be processed');    
                accountsToBeProcessed.put((Id) con.AccountId, (Contact) con);
            }
        }
        if(!accountsToBeProcessed.isEmpty())
        {
            System.debug('inside update contact trigger handler'+ accountsToBeProcessed);
            AccountHandlerService.updateAccounts(accountsToBeProcessed);
        }      
    }
}