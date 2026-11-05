// System.debug('hello, world');

// Contact con = [select Id from contact where Id = '003As00001CRlBAIA1'];
// con.Is_Primary__c = true;
// update con;
// List<Contact> contacts = new List<Contact>();
// Boolean isPrimary = false;



// for(Integer i =0; i < 5; i++ )
// {
//     if (i / 2 == 0)
//     {
//         isPrimary = true;   
//     }
//     
// List<Contact> contacts = [SELECT Id from Contact where AccountId = '001As000019M7TOIA0'];
// Contact con = [select id from Contact where Id = '003As00001CTLhCIAX'];
// con.Is_Primary__c = false;
// update con;
//Contact con = new Contact(LastName='TestContactCount3', AccountId = '001As000019M7TOIA0');
//insert con;

List<Account> accs = [SELECT Name, (select Name from Contacts) From Account where Id = '001gK00001UJQOPQA5' LIMIT 1];

for(Account acc : accs)
{
    for(Contacts con : acc.Contacts)
    {
        System.debug('contact  details ' + con.Name);
    }
}
