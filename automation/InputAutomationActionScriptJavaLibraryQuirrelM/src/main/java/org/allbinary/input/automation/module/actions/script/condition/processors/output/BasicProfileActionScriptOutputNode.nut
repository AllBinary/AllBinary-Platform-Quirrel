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

::BasicProfileActionScriptOutputNode <- class(::JObject) {
    static jclassname = "BasicProfileActionScriptOutputNode";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ";

    function initFields_BasicProfileActionScriptOutputNode() {
    }
    

    function jinit_BasicProfileActionScriptOutputNode_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicProfileActionScriptOutputNode();
        local actionNode = ::DomSearchHelper.getNode_2(::GenericProfileActionScriptOutputData.staticGet_NAME(), node.getChildNodes_0());
        return this;
    }
    

    function jinit_BasicProfileActionScriptOutputNode_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicProfileActionScriptOutputNode();
        return this;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::GenericProfileActionScriptOutputData.staticGet_NAME());
        return node;
    }
}


