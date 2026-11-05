public with sharing class OpportunityHandler {
    
    public static void performSingleOpportunity(Opportunity req)
    {
         Opportunity opp = new Opportunity(
             Name = req.name,
             description = req.description,
             StageName = req.stageName,
             closeDate = req.closeDate
         );
         insert opp;
    }
    public static void performCompositeOpportunity(List<Opportunity> req)
    {
        List<Opportunity> opps = new List<Opportunity>();
        for(Opportunity opp : req)
        {
            Opportunity singleOpp = new Opportunity(
                Name = opp.name,
                description = opp.description,
                StageName = opp.stageName,
                closeDate = opp.closeDate
            );
            opps.add(singleOpp);
        }
        insert opps;

    }
}