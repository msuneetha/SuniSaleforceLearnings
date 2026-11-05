public class AccountsAtRiskHandler {
    
    public static void accountsAtRisk(List<Case> cases)
    {
        Set<Id> caseIds = new Set<id>();
        for(Case caseId: cases)
        {
            caseIds.add(caseId.Id);
        }
        Map<Id, Integer> accountsAtRisk = new Map<Id,Integer>();
        for(AggregateResult ar: [SELECT AccountId, count(Id) casesAtRisk FROM CASE WHERE Id IN: caseIds 
                                 AND Priority = 'High' 
                                 AND Status != 'Closed' 
                                 GROUP BY AccountId])
        {
            accountsAtRisk.put((Id)ar.get('AccountId'), (Integer)ar.get('casesAtRisk'));
        }
        List<Account> accounts = [SELECT Id from Account WHERE Id IN: accountsAtRisk.keySet()];
        
        for(Account acc: accounts)
        {
            if(accountsAtRisk.containsKey(acc.Id))
            {
                //acc.Account_At_Risk__c = true;
            }
        }
        
        update accounts;
    }

}