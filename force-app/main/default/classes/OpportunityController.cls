public with sharing class OpportunityController {
    public static void closedWonCalculation(List<Opportunity> opps)
    {
        Set<id> oppIds = new Set<Id>();
        for(Opportunity opp: opps)
        {
            oppIds.add(opp.Id);
        }
        Map<Id, Decimal> accountAmounts = new Map<Id, Decimal>();
        for(AggregateResult ar: [SELECT AccountId, SUM(Amount) amt FROM Opportunity where Id in :oppIds and StageName = 'CLOSED WON' 
                                 GROUP BY AccountId])
        {
            Decimal amount = (Decimal) ar.get('amt');
            Id id = (Id) ar.get('AccountId');
            accountAmounts.put(id, amount);
        }
        
        List<Account> accounts = [SELECT Id, Name from Account where Id in :accountAmounts.keySet()];
        for(Account acc :accounts)
        {
            if(accountAmounts.containsKey(acc.Id))
            {
                //acc.Amount = accountAmounts.get(acc.Id);
            }
        }
        
        update accounts;
    }

}