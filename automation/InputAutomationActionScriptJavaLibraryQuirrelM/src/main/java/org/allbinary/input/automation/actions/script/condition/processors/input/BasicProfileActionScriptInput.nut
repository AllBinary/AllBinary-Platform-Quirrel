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

::BasicProfileActionScriptInput <- class(::BasicProfileActionScriptProcessor) {
    static jclassname = "BasicProfileActionScriptInput";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ProfileActionScriptInputInterface ";
    logUtil = null;
    inputRobotInterface = null;
    time = 0;

    function initFields_BasicProfileActionScriptInput() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.inputRobotInterface = null;
        this.time = 0;
    }
    

    function jinit_BasicProfileActionScriptInput_2(label, node) {
        ::BasicProfileActionScriptProcessor.jinit_BasicProfileActionScriptProcessor_2.call(this, label, node);
        this.initFields_BasicProfileActionScriptInput();
        this.logUtil.putF_3((this.commonStrings.START + label), this, this.commonStrings.CONSTRUCTOR);
        local actionNode = ::DomSearchHelper.getNode_2(::GenericProfileActionScriptInputData.staticGet_TYPE(), node.getChildNodes_0());
        local inputTypeString = ::DomNodeHelper.getTextNodeValue_1(actionNode);
        local timeNode = ::DomSearchHelper.getNodeNoThrow_2(::GenericProfileActionScriptInputData.staticGet_DELAY(), node.getChildNodes_0());
        if ((timeNode != null)) {
            local delayString = ::DomNodeHelper.getTextNodeValue_1(timeNode);
            this.setTime_1(::jcall(::Integer.valueOf_1(delayString), "intValue_0"));
        } else {
            this.setTime_1(0);
        }
        this.setInputRobotInterface_1(::InputRobotFactory.getInstance_0().get_1(inputTypeString));
        return this;
    }
    

    function jinit_BasicProfileActionScriptInput_1(label) {
        ::BasicProfileActionScriptProcessor.jinit_BasicProfileActionScriptProcessor_1.call(this, label);
        this.initFields_BasicProfileActionScriptInput();
        this.logUtil.putF_3((this.commonStrings.START + label), this, this.commonStrings.CONSTRUCTOR);
        local inputRobotFactory = ::InputRobotFactory.getInstance_0();
        local hashtable = inputRobotFactory.get_0();
        local set = hashtable.keySet_0();
        local iterator = set.iterator_0();
        this.setInputRobotInterface_1(inputRobotFactory.get_1(iterator.next_0()));
        this.setTime_1(0);
        return this;
    }
    

    function getTime_0() {
        return this.time;
    }
    

    function setTime_1(time) {
        this.time = time;
    }
    

    function BasicProfileActionScriptInput_toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::GenericProfileActionScriptInputData.staticGet_TYPE(), ::jcall(this.getInputRobotInterface_0(), "getName_0"));
        hashMap.put_2(::GenericProfileActionScriptInputData.staticGet_DELAY(), ::Integer.toString_1(this.getTime_0()));
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::ModDomHelper.createNodeWithValueNodes_3(document, ::GenericProfileActionScriptInputData.staticGet_NAME(), this.BasicProfileActionScriptInput_toHashMap_0());
        return node;
    }
    

    function setInputRobotInterface_1(inputRobotInterface) {
        this.inputRobotInterface = inputRobotInterface;
    }
    

    function getInputRobotInterface_0() {
        return this.inputRobotInterface;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::BasicProfileActionScriptProcessor.toString_0.call(this));
        stringBuffer.append_1(" Input Type: ");
        if ((this.getInputRobotInterface_0() != null)) {
            stringBuffer.append_1(::jcall(this.getInputRobotInterface_0(), "getName_0"));
        } else {
            stringBuffer.append_1(::StringUtil.getInstance_0().NULL_STRING);
        }
        stringBuffer.append_1(" Time: ");
        stringBuffer.appendlong_1(this.getTime_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


