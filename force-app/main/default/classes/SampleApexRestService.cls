@RestResource(urlmapping='/opportunityDetails/*')
global with sharing class SampleApexRestService {
    @HttpGet
    global static Opportunity  getOpportinities() {
        RestRequest req = RestContext.request; 
        Id oppId = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);
        Opportunity opp = [SELECT Id, Name from Opportunity WHERE Id = :oppId LIMIT 1];
        return opp;        
    }
    @HttpPost
    global static void  postOpportinities() {
        
        RestRequest req = RestContext.request;
        System.debug('Incoming request body '+ req.requestBody);
        String input = req.requestBody.toString();
        System.debug('Incoming request '+ input);
        
        String actionName = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);
        if(actionName == 'singleopportunity')
        {
            
            Opportunity oppReq = (Opportunity) JSON.deserialize(input, Opportunity.class);
            OpportunityHandler.performSingleOpportunity(oppReq);
        }
        else{
            List<Opportunity> oppReq = (List<Opportunity>) JSON.deserialize(input, List<Opportunity>.class);
            OpportunityHandler.performCompositeOpportunity(oppReq);
        }
    }
    
}