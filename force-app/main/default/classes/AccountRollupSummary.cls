public with sharing class AccountRollupSummary {
    public static void AccountRollup(List<Contact> contacts) {
        Set<Id> accountIds;

        for(Contact con: contacts)
        {
          accountIds.add(con.AccountId);  
        }
        Map<Id, Integer> accountsContactCounts = new Map<Id, Integer>();
        for(Aggregateresult ar: [SELECT AccountId, COUNT(Id) cnt FROM Contact where AccountId IN: accountIds
                                    GROUP BY AccountId])
            {
                accountsContactCounts.put((Id)ar.get('AccountId'), (Integer)ar.get('cnt'));
            }
        List<Account> accounts = [SELECT Id from Account where Id IN : accountsContactCounts.keySet()];
        for(Account acc: accounts)
        {
            if(accountsContactCounts.containsKey(acc.Id))
            {
                //acc.contactCount = accountsContactCounts.get('AccountId');
            }
        }
        insert accounts;
    }
}