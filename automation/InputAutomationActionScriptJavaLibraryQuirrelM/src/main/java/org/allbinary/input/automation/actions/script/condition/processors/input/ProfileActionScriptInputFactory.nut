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
// package org.allbinary.input.automation.actions.script.condition.processors.input

::ProfileActionScriptInputFactory <- class(::JObject) {
    static jclassname = "ProfileActionScriptInputFactory";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";

    function initFields_ProfileActionScriptInputFactory() {
    }
    

    function jinit_ProfileActionScriptInputFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ProfileActionScriptInputFactory();
        return this;
    }
    

    function getInstance_1(node) {
        local profileActionScriptInputInterface = null;
        if ((::DomSearchHelper.getNodeNoThrow_2(::KeyboardActionScriptInputData.staticGet_NAME(), node.getChildNodes_0()) != null)) {
            profileActionScriptInputInterface = ::KeyboardActionScriptInput().jinit_KeyboardActionScriptInput_1(node);
        } else if ((::DomSearchHelper.getNodeNoThrow_2(::MouseActionScriptInputData.staticGet_NAME(), node.getChildNodes_0()) != null)) {
            profileActionScriptInputInterface = ::MouseActionScriptInput().jinit_MouseActionScriptInput_1(node);
        } else {
            throw ::Exception().jinit_Exception_1("No Such ActionScript Input");
        }
        return profileActionScriptInputInterface;
    }
}


