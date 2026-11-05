public with sharing  abstract class AbstractTriggerHandler {
    Static Set<String> triggerHandler = new Set<String>();

    public void run(String handlerName)
    {
        //can add custom meta data logic and exit if false
        Boolean isTriggerEnabled = Is_Triggers_Active__mdt.getInstance('Trigger_Enabled')?.Triggers_Enabled__c;
        if(!isTriggerEnabled)
        {
            System.debug('Meta data is disabled');
            return;
        }
        //Already processed the trigger and prevent recursion
        String uniqueContextKey = handlerName + '_' + Trigger.operationType;
        if(triggerHandler.size() > 0 && triggerHandler.contains(uniqueContextKey)) 
        {
            return;
        }
        
        triggerHandler.add(uniqueContextKey);

        switch on Trigger.operationType {
            when BEFORE_INSERT {
                this.beforeInsert();
            }
            when BEFORE_UPDATE {
                this.beforeUpdate();
            }
            when AFTER_INSERT {
                this.afterInsert();
            }
            when AFTER_UPDATE {
                this.afterUpdate();
            }
        }
    }
    //these are abstract methods and who ever overrides these can implement the logic
    protected virtual void beforeInsert(){}
    protected virtual void afterInsert(){}
    protected virtual void beforeUpdate(){}
    protected virtual void afterUpdate(){}

}