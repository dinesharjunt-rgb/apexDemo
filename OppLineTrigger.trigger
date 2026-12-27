trigger OppLineTrigger on OpportunityLineItem (after insert,after update, before delete) {

if(Trigger.isAfter && Trigger.isInsert)
 {
     OppLineTriggerHandler.handleAfterInsert(Trigger.new);
 }

    else if(Trigger.isAfter && Trigger.isUpdate)
{
        OppLineTriggerHandler.handleAfterUpdate(Trigger.new);
    }

  else if (Trigger.isBefore && Trigger.isDelete)
  {
      OppLineTriggerHandler.handleBeforeDelete(Trigger.old);
  }
}
