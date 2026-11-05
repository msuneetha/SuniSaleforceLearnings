public with sharing class ContactPrimaryLogic {
    public static void contactPrimaryHandler(List<Contact> contacts)
    {
        Set<Id> accountsFromContacts = new Set<Id>();
        //fetch all Account ids for the given contacts
        for(Contact con: contacts)
        {
            accountsFromContacts.add(con.AccountId);
        }
        if(accountsFromContacts.isEmpty()) return;
        //fetch all the Contacts assocaited with each Account
      List<Contact> existingPrimaryContacts = [SELECT AccountId, Id, Is_Primary__c from Contact 
                                  where AccountId IN : accountsFromContacts and Is_Primary__c = true];
    
        //current account to current contact primary map
        Map<Id, Contact> currentprimaryMapping = new Map<Id, Contact>();
        for(Contact con: existingPrimaryContacts)
        {
            currentprimaryMapping.put(con.AccountId, con);
        }

        //contacts to Update
        List<Contact> contactsToUpdate = new List<Contact>();
        for(Contact newPrimary: contacts)
        {
            if(currentprimaryMapping.containsKey(newPrimary.AccountId))
            {
                Contact oldPrimary = currentprimaryMapping.get(newPrimary.AccountId);
            }
        }
    }

}