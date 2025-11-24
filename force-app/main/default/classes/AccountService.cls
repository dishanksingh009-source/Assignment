public with sharing class AccountService {

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(String searchKey) {
        String key = '%' + searchKey + '%';
        return [
            SELECT Id, Name, Phone, Industry 
            FROM Account
            WHERE Name LIKE :key
            LIMIT 50
        ];
    }

    @AuraEnabled
    public static List<Contact> getContacts(Id accountId) {
        return [
            SELECT Id, Name, Email, Phone 
            FROM Contact
            WHERE AccountId = :accountId
            ORDER BY Name
        ];
    }
}
