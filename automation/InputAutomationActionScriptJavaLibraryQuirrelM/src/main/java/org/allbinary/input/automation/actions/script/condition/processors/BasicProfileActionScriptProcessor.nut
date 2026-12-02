/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors

::BasicProfileActionScriptProcessor <- class(::ProfileActionScriptItem) {
    static jclassname = "BasicProfileActionScriptProcessor";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors";
    static jinterfaces = " ProfileActionScriptProcessorInterface ";

    function initFields_BasicProfileActionScriptProcessor() {
    }
    

    function jinit_BasicProfileActionScriptProcessor_2(label, node) {
        ::ProfileActionScriptItem.jinit_ProfileActionScriptItem_2.call(this, label, node);
        this.initFields_BasicProfileActionScriptProcessor();
        return this;
    }
    

    function jinit_BasicProfileActionScriptProcessor_1(label) {
        ::ProfileActionScriptItem.jinit_ProfileActionScriptItem_1.call(this, label);
        this.initFields_BasicProfileActionScriptProcessor();
        return this;
    }
    

    function actionPerformed_1(actionEvent) {
        ::ProfileActionScriptItem.actionPerformed_1.call(this, actionEvent);
        if ((::jcall(actionEvent.getActionCommand_0(), "compareTo_1", ::jinheritedstatic(::BasicProfileActionScriptProcessor, "DELETE")) == 0)) {
            if (::jinstanceof(this.getParent_0(), "ProfileActionScriptConditionInterface")) {
                local profileActionScriptConditionInterface = this.getParent_0();
                profileActionScriptConditionInterface.removeProcessor_1(this);
                ::JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().updateJTree_0();
            }
        }
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::GenericProfileActionScriptProcessorData.staticGet_NAME());
        return node;
    }
}


