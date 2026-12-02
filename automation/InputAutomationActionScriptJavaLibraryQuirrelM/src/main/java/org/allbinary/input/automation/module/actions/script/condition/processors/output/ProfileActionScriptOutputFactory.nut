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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output

::ProfileActionScriptOutputFactory <- class(::JObject) {
    static jclassname = "ProfileActionScriptOutputFactory";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ";

    function initFields_ProfileActionScriptOutputFactory() {
    }
    

    function jinit_ProfileActionScriptOutputFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ProfileActionScriptOutputFactory();
        return this;
    }
    

    function getInstance_1(node) {
        local profileActionScriptOutputInterface = null;
        if ((::DomSearchHelper.getNodeNoThrow_2(::ImageActionScriptOutputData.staticGet_NAME(), node.getChildNodes_0()) != null)) {
            profileActionScriptOutputInterface = ::ImageActionScriptOutput().jinit_ImageActionScriptOutput_1(node);
        } else {
            throw ::Exception().jinit_Exception_1("No Such ActionScript Output");
        }
        return profileActionScriptOutputInterface;
    }
}


