public class ContactVIPPropagatorQueueable implements Queueable 
{
    List<Account> accounts = new List<Account>();
	public ContactVIPPropagatorQueueable(List<Account> accounts)
    {
        this.accounts = accounts;
    }
    
    public void execute(System.QueueableContext qe)
    {
        Map<Id, String> accountStatus = new Map<Id, String>();
        for(Account acc: this.accounts)
        {
            accountStatus.put((Id)acc.Id, (String)acc.Account_Status__c);
        }
        
        List<Contact> contacts = [SELECT ID, Name FROM CONTACT WHERE AccountId IN : accountStatus.keySet()
                                 AND Account.Account_Status__c = 'VIP'
                                 LIMIT 200]; 
       
            if(contacts.isEmpty())
            {
                return;
            }		
            for(Contact con :contacts)
            {
                con.priority__c = 'High';
            }
            Integer remainingCount = [SELECT COUNT() FROM CONTACT WHERE AccountId IN : accountStatus.keySet()
                                 AND Account.Account_Status__c = 'VIP' 
                				 AND priority__c != 'High' LIMIT 1];
          if(remainingCount > 0)
          {
              system.enqueueJob(this.accounts);
          }
        }
    	
    }