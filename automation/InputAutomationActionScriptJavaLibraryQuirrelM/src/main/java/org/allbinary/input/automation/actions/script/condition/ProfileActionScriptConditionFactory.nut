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
// package org.allbinary.input.automation.actions.script.condition

::ProfileActionScriptConditionFactory <- class(::JObject) {
    static jclassname = "ProfileActionScriptConditionFactory";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ";

    function initFields_ProfileActionScriptConditionFactory() {
    }
    

    function jinit_ProfileActionScriptConditionFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ProfileActionScriptConditionFactory();
        return this;
    }
    

    function getInstance_1(node) {
        local profileActionScriptConditionInterface = null;
        if ((::DomSearchHelper.getNodeNoThrow_2(::ColorAtActionScriptConditionData.staticGet_NAME(), node.getChildNodes_0()) != null)) {
            profileActionScriptConditionInterface = ::ColorAtActionScriptCondition().jinit_ColorAtActionScriptCondition_1(node);
        } else if ((::DomSearchHelper.getNodeNoThrow_2(::TimeIntervalActionScriptConditionData.staticGet_NAME(), node.getChildNodes_0()) != null)) {
            profileActionScriptConditionInterface = ::TimeIntervalActionScriptCondition().jinit_TimeIntervalActionScriptCondition_1(node);
        } else if ((::DomSearchHelper.getNodeNoThrow_2(::AlwaysActionScriptConditionData.staticGet_NAME(), node.getChildNodes_0()) != null)) {
            profileActionScriptConditionInterface = ::AlwaysActionScriptCondition().jinit_AlwaysActionScriptCondition_1(node);
        }
        return profileActionScriptConditionInterface;
    }
}


