public with sharing class AccountSearchController {
    public List<Account> results { get; private set; }

    public PageReference search() {
        String name = ApexPages.currentPage().getParameters().get('name');
        String query = 'SELECT Id, Name FROM Account WHERE Name = \'' + name + '\'';
        results = Database.query(query);
        return null;
    }

    public List<Account> searchByOwner() {
        String owner = ApexPages.currentPage().getParameters().get('owner');
        String query = 'SELECT Id, Name FROM Account WHERE Owner.Name = \'' + owner + '\'';
        return Database.query(query);
    }

    public PageReference searchSafe() {
        String name = ApexPages.currentPage().getParameters().get('name');
        results = [SELECT Id, Name FROM Account WHERE Name = :name];
        return null;
    }
}
