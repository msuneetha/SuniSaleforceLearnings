public with sharing class OpportunityAmountHandler {
    public static void opportunityamounthandler(List<Opportunity> opps)
    {
        Set<Id> masterOpps = new Set<Id>();
        //Fetching the master opportunity IDs
        for(Opportunity opp: opps)
        {
            masterOpps.add(opp.Parent_Opportunity__c);
        }
        //Calculation the Sum of the child Opportunity Items grouped by the master opportunity ID
        Map<Id, Decimal> opportunityAmount = new Map<Id, Decimal>();
        for(AggregateResult ar : [SELECT Parent_Opportunity__c, SUM(Amount)amount FROM Opportunity WHERE 
                                   Parent_Opportunity__c IN : masterOpps
                                   GROUP BY Parent_Opportunity__c])
        {
            opportunityAmount.put((Id)ar.get('Parent_Opportunity__c'), (Decimal)ar.get('amount'));
        }
        //Fetch all the Master Opportunities 
        List<Opportunity> masterList = [SELECT ID from Opportunity WHERE Parent_Opportunity__c IN : opportunityAmount.keySet()];

        for(Opportunity masterOpp : masterList)
        {
            if(opportunityAmount.containsKey(masterOpp.Parent_Opportunity__c))
            {
                masterOpp.Amount = opportunityAmount.get(masterOpp.Parent_Opportunity__c);
            }
        }
        try{
            List<Database.SaveResult> resList = Database.update(masterList, false);
            for(Database.SaveResult res: resList)
            {
                if(!res.isSuccess())
                {
                    system.debug('DB update failed' + res.toString());
                }
            }
        }catch(Exception e)
        {
            System.debug('Exception occured while udpating the DB');
        }
        

    } 

}