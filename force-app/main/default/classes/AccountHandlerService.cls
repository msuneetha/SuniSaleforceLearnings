public with sharing class AccountHandlerService {
    public static void updateContactCountInAccount(Set<Id> accounts)
    {
        Map<Id, Integer> ContactCountsMap = new Map<Id, Integer>();
        for(AggregateResult ar : [SELECT AccountId, count(Id) total 
                                    FROM Contact WHERE 
                                    AccountId IN :accounts 
                                    GROUP BY AccountId])
            {
                ContactCountsMap.put((Id) ar.get('AccountId'), (Integer) ar.get('total'));
            }
            List<Account> accs = [SELECT Id from Account where Id IN : ContactCountsMap.keySet()];
            for(Account acc : accs)
            {
                if(ContactCountsMap.containsKey(acc.Id))
                {
                acc.contactCount__c = ContactCountsMap.get(acc.Id);
                }
            }
            try {
                update accs;
            } catch (Exception e) {
                System.debug('Error occured when updating accs');
            }
    }
    
    public static void updatePrimaryContactsForAccounts(Map<Id, Contact> accountsToUpdate)
    {
        List<Account> accounts = [SELECT Id from Account where Id IN : accountsToUpdate.keySet()];
        for(Account acc : accounts)
        {
            acc.Primary_Contact__c = accountsToUpdate.get(acc.Id).Id;        
        }
        try{
            update accounts;
        }catch(Exception e)
        {
            System.debug('Exception occured during update ' + e);
        }
    }


    public static void updateAccounts(Map<Id, Contact> contactsToProcess)
    {
        System.debug('inside update account handler service'+ contactsToProcess);
        List<Account> accountsToBeUpdated = [SELECT Id from Account where Id IN: contactsToProcess.keySet()];
        for(Account acc : accountsToBeUpdated)
        {
            if(contactsToProcess.containsKey(acc.Id) && contactsToProcess.get(acc.Id).Is_Primary__c == false)
            {
                acc.Primary_Contact__c = null;
            }
            else{
                acc.Primary_Contact__c = contactsToProcess.get(acc.Id).Id;
            }
        }
        if(!accountsToBeUpdated.isEmpty())
        {
            System.debug('inside update account'+ accountsToBeUpdated);
            update accountsToBeUpdated;
        }
    }
}