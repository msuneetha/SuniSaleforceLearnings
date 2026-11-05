public class AccountsOpportunityPipelineHandler {
    public static void calculatePipeline(List<Opportunity> opps)
    {
        Set<Id> accIds = new Set<Id>();
        //fetch list of modified opportunities
        for(Opportunity opp: opps)
        {
            accIds.add(opp.AccountId);
        }
        //now i need to fetch all the opportunities associated to the accounts
        Map<Id, Decimal> accountPipeline = new Map<Id, Decimal>();
        //get all associated accounts related to the updated opportunities
        //
        for(AggregateResult ar: [SELECT ACCOUNTID, SUM(AMOUNT)total FROM OPPORTUNITY WHERE 
                                ISCLOSED = FALSE AND ID IN :accIds
                                GROUP BY ACCOUNTID])
        {
            accountPipeline.put((Id)ar.get('ACCOUNTID'), (Decimal)ar.get('total'));
        }
        List<Account> accounts = [SELECT ID, AnnualRevenue FROM ACCOUNT WHERE ID IN: accountPipeline.keySet()];
        //
        for(Account acc: accounts)
        {
            if (accountPipeline.containsKey(acc.Id)){
                acc.AnnualRevenue = accountPipeline.get(acc.Id);
            }
        }
        update accounts;
        
    }

}