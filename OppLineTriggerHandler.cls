public class OppLineTriggerHandler {
 public static void handleAfterInsert(List<OpportunityLineItem> newLineItem)

   {
       syncSalesOrderLine(newLineItem);
   }

  public static void handleAfterUpdate(List<OpportunityLineItem> newLineItem)
  {
      syncSalesOrderLine(newLineItem);
  }

 public static void syncSalesOrderLine(List<OpportunityLineItem> lineItem)
 {
     Set<Id> opportunityIds=new Set<Id>();
     Set<String> lineItemIds=new Set<String>();
   for(OpportunityLineItem li:lineItem)
   {
       opportunityIds.add(li.OpportunityId);
       lineItemIds.add(String.valueOf(li.Id));

   }
   Map<Id,Sales_Order__c> salesOrderMap=new Map<Id, Sales_Order__c>();
   for(Sales_Order__c so:[ Select Id,Opportunity__c from Sales_Order__c where Opportunity__c in : opportunityIds])
   {
       salesOrderMap.put(so.Opportunity__c,so);
   }
  Map<String, Sales_Order_Line__c> salesOrderLineMap=new Map<String,Sales_Order_Line__c>();
 for(Sales_Order_Line__c so:[Select Id,Opportunity_Line_Item_Id__c from Sales_Order_Line__c where Opportunity_Line_Item_Id__c in:lineItemIds])

 {
     salesOrderLineMap.put(so.Opportunity_Line_Item_Id__c,so);
 }
 List<Sales_Order_Line__c> salesOrderLines=new List<Sales_Order_Line__c>();
 for(OpportunityLineItem li:lineItem)

     {
         Sales_Order__c correspondingOrder=salesOrderMap.get(li.OpportunityId);
         if(correspondingOrder == null)
         {continue;}
          String liKey=String.valueOf(li.id);
          Sales_Order_Line__c sol;
          if(salesOrderLineMap.containsKey(liKey))
          {
              sol=salesOrderLineMap.get(liKey);
          }
          else
          {
              sol=new Sales_Order_Line__c();
              sol.Opportunity_Line_Item_Id__c=liKey;
              sol.Name=liKey;
          }
         sol.Sales_Order__c=correspondingOrder.Id;
         sol.Quantity__c=li.Quantity;
         sol.Unit_Price__c=li.UnitPrice;
         sol.Total_Price__c=li.TotalPrice;
         salesOrderLines.add(sol);
     }
     if(!salesOrderLines.isEmpty())
     {
         upsert salesOrderLines;
     }
      
 }
   public static void handleBeforeDelete(List<OpportunityLineItem> oldLineItems)
   {
       Set<String> lineItemIds=new Set<String>();
       for(OpportunityLineItem li:oldLineItems)
       {
           lineItemIds.add(String.valueOf(li.id));
       }
      List<Sales_Order_Line__c> salesOrderLines=[Select Id from Sales_Order_Line__c where Opportunity_Line_Item_Id__c in :lineItemIds];
    if(!salesOrderLines.isEmpty())
    {
        delete salesOrderLines;
    }
   }
}
