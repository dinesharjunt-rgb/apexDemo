public class OppTriggerHandler {
    
   public static void handleAfterInsert(List<Opportunity> newOpportunity)

   {
       syncSalesOrder(newOpportunity);
   }

  public static void handleAfterUpdate(List<Opportunity> newOpportunity)
  {
      syncSalesOrder(newOpportunity);
  }


  public static void syncSalesOrder(List<Opportunity> opportunity)
  {
      Set<Id> opportunityId=new Set<Id>();
      for(Opportunity opp:opportunity)
      {
          opportunityId.add(opp.Id);
      }
    

     Map<Id, Sales_Order__c> salesOrderMap = new Map<Id, Sales_Order__c>();
      
      for(Sales_Order__c so:[ Select Id, Opportunity__c from Sales_Order__c where Opportunity__c in:opportunityId])
      {
          salesOrderMap.put(so.Opportunity__c, so);
      }
     

   List<Sales_Order__c> salesOrders= new List<Sales_Order__c>();
  for(Opportunity opp: opportunity)
  {
      Sales_Order__c so;
     if(salesOrderMap.containskey(opp.Id))
     {
         so=salesOrderMap.get(Opp.Id);
     }
   else
   {
       so=new Sales_Order__c();
      so.Opportunity__c = opp.Id;
   }
  so.Name=opp.Name;
  so.Amount__c=opp.Amount;
  so.Close_Date__c=opp.CloseDate;
  so.Stage__c=opp.StageName;
  salesOrders.add(so);
  }
  if(!salesOrders.isEmpty())
  {
      upsert salesOrders;
  }
  }
  public static void handleBeforeDelete(List<Opportunity> oldOpportunity)
  {
      Set<Id> opportunityId=new Set<Id>();
      for(Opportunity opp:oldOpportunity)
      {
          opportunityId.add(opp.Id);
      }

  List<Sales_Order__c> salesOrders=[ Select Id from Sales_Order__c where Opportunity__c in: opportunityId];

  Set<Id> salesOrderIds= new Set<Id>();
  for(Sales_Order__c so: salesOrders)
  {
      salesOrderIds.add(so.Id);
  }
  
 List<Sales_Order_Line__c> salesOrderLines=new List<Sales_Order_Line__c>();
 if(!salesOrderIds.isEmpty())
 {
     salesOrderLines=[Select Id from Sales_Order_Line__c Where Sales_Order__c in :salesOrderIds];
 }
 if(!salesOrderLines.isEmpty())
 {
     delete salesOrderLines;
 }

 if(!salesOrders.isEmpty())
 {
     delete salesOrders;
 }
 
  }
}
