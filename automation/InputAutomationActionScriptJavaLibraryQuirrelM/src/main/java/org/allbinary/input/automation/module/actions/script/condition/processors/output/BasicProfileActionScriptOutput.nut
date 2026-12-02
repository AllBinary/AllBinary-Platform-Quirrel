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

::BasicProfileActionScriptOutput <- class(::BasicProfileActionScriptProcessor) {
    static jclassname = "BasicProfileActionScriptOutput";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ProfileActionScriptOutputInterface ";

    function initFields_BasicProfileActionScriptOutput() {
    }
    

    function jinit_BasicProfileActionScriptOutput_2(label, node) {
        ::BasicProfileActionScriptProcessor.jinit_BasicProfileActionScriptProcessor_2.call(this, label, node);
        this.initFields_BasicProfileActionScriptOutput();
        return this;
    }
    

    function jinit_BasicProfileActionScriptOutput_1(label) {
        ::BasicProfileActionScriptProcessor.jinit_BasicProfileActionScriptProcessor_1.call(this, label);
        this.initFields_BasicProfileActionScriptOutput();
        return this;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::GenericProfileActionScriptOutputData.staticGet_NAME());
        return node;
    }
}


