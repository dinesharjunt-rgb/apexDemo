trigger OppTrigger on Opportunity (before delete, after insert, after update) {

 if(Trigger.isAfter && Trigger.isInsert)
 {
     OppTriggerHandler.handleAfterInsert(Trigger.new);
 }

    else if(Trigger.isAfter && Trigger.isUpdate)
{
        OppTriggerHandler.handleAfterUpdate(Trigger.new);
    }

  else if (Trigger.isBefore && Trigger.isDelete)
  {
      OppTriggerHandler.handleBeforeDelete(Trigger.old);
  }
}
