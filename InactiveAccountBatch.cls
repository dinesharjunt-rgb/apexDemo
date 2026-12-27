public class InactiveAccountBatch implements Database.Batchable<SObject>{

 public Database.QueryLocator start(Database.BatchableContext bc)
 {
     Date cutOffDate=Date.today().addDays(-90);
      return Database.getQueryLocator([Select Id,Account_Status__c,LastActivityDate from Account where Account_Status__c='Active'
       and LastActivityDate!=NULL and LastActivityDate <:cutOffDate]);
 }

 public void execute(Database.BatchableContext bc,List<Account> scope)
 {
     List<Account> accountsToUpd=new List<Account>();
     for(Account acc:scope)
     {
         acc.Account_Status__c='Inactive';
         accountsToUpd.add(acc);
     }
    if(!accountsToUpd.isEmpty())
    {
        update accountsToUpd;
    }
 }
  public void finish(Database.BatchableContext bc)
  {
      System.debug('Inactive acc batch completed successfully');
  }

}
