public class LeadEmailParsingHandler {
    public static void emailParse(List<Lead> leads)
    {
        Set<String> publicDomains = new Set<String>{'gmail.com','yahoo.com','hotmail.com'};
        
        for(Lead incomingLead: leads)
        {            
                String email = incomingLead.email;
            	
            	if(String.isEmpty(email) || !email.contains('@'))
                {
                    continue;
                }
            	List<String> splitEmail = email.split('@');
            	if(splitEmail.size() < 2)
                {
                    continue;
                }

                String domain = splitEmail[1].toLowerCase();
            	if(publicDomains.contains(domain))
                {
                    continue;
                }
            	Integer lastDotIndex = domain.lastIndexOf('.');
            	String companyName = (lastDotIndex != -1)? domain.substring(0,lastDotIndex): domain; 
            	companyName =  companyName.replace('-',' ').replace('.',' ');
            	if(String.isBlank(incomingLead.Company) || incomingLead.Company == 'Unknown')
                {
                    incomingLead.Company = companyName;
                }
                
         }          
      }
  }