@RestResource(urlMapping='/v1/ProvisionOrder/*')
global class CustomRestApexClass {
    public class OrderWrapper{
        public String accountId;
        public Integer contractDurationMonths;
        public Date startDate;
        public String externalOrderNumber;
    }
	
    @HttpPost
    global static void provisionNewOrder()
    {
        RestRequest req =  RestContext.request;
        RestResponse res = RestContext.response;
        try{
       		String jsonBody = req.requestBody.toString();
            OrderWrapper request = (OrderWrapper) JSON.deserialize(jsonBody, OrderWrapper.class);
            Contract con = new Contract();
            con.AccountId = request.accountId;
            con.ContractTerm = request.contractDurationMonths;
            con.StartDate = request.startDate;
            con.Description ='This is external order number ' + request.externalOrderNumber;
        	
            upsert con;
            
            res.statusCode = 200;
            res.responseBody =Blob.valueOf('success response');
            
            }catch(Exception e){
                res.statusCode = 400;
                res.responseBody =Blob.valueOf('exception occured');
            }
    }
}