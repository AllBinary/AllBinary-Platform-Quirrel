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

::KeyboardActionScriptInput <- class(::BasicProfileActionScriptInput) {
    static jclassname = "KeyboardActionScriptInput";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " KeyboardActionScriptInputInterface ";
    logUtil = null;
    keyArray = null;
    keyboardActionScriptInputJPanel = null;
    press = false;
    release = false;
    delayBetweenKeys = 0;

    function initFields_KeyboardActionScriptInput() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.keyArray = [::KeySingletonFactory.getInstance_1(::KeyEvent.staticGet_VK_0())];
        ;
        ;
        ;
        ;
    }
    function staticGet_NAME() {
        if (!("KeyboardActionScriptInput.NAME" in ::jstatic)) {
            ::jstatic["KeyboardActionScriptInput.NAME"] <- null;
            ::jstatic["KeyboardActionScriptInput.NAME"] <- "Keyboard";
        }
        return ::jstatic["KeyboardActionScriptInput.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["KeyboardActionScriptInput.NAME"] <- value;
        return value;
    };
    

    function jinit_KeyboardActionScriptInput_1(node) {
        ::BasicProfileActionScriptInput.jinit_BasicProfileActionScriptInput_2.call(this, ::KeyboardActionScriptInput.staticGet_NAME(), node);
        this.initFields_KeyboardActionScriptInput();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local actionNode = ::DomSearchHelper.getNode_2(::KeyboardActionScriptInputData.staticGet_NAME(), node.getChildNodes_0());
        if ((actionNode != null)) {
            local nodeList = actionNode.getChildNodes_0();
            local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                local childNode = nodeList.item_1(index);
                if (::jcall(childNode.getNodeName_0(), "startsWith_1", ::KeyboardActionScriptInputData.staticGet_KEY())) {
                    local keyString = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    vector.add_1(::Integer.valueOf_1(keyString));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::KeyboardActionScriptInputData.staticGet_DELAY_BETWEEN_KEYS()) == 0)) {
                    local time = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.setDelayBetweenKeys_1(::jcall(::Integer.valueOf_1(time), "intValue_0"));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::KeyboardActionScriptInputData.staticGet_PRESS()) == 0)) {
                    local value = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.setPress_1(::Boolean.valueOf_1(value));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::KeyboardActionScriptInputData.staticGet_RELEASE()) == 0)) {
                    local value = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.setRelease_1(::Boolean.valueOf_1(value));
                } else {
                    throw ::Exception().jinit_Exception_1("Action Script Input Unknown Node");
                }
            }
            this.setKeyArray_1(vector.toArrayType_1(::jnewarray(vector.size_0(), null)));
        } else {
            throw ::Exception().jinit_Exception_1("Action Script Input Node Null");
        }
        this.setAllowsChildren_1(false);
        if ((!this.isPress_0() && !this.isRelease_0())) {
            this.setNormal_0();
        }
        this.keyboardActionScriptInputJPanel = ::KeyboardActionScriptInputJPanel().jinit_KeyboardActionScriptInputJPanel_1(this);
        return this;
    }
    

    function jinit_KeyboardActionScriptInput_0() {
        ::BasicProfileActionScriptInput.jinit_BasicProfileActionScriptInput_1.call(this, ::KeyboardActionScriptInput.staticGet_NAME());
        this.initFields_KeyboardActionScriptInput();
        if ((!this.isPress_0() && !this.isRelease_0())) {
            this.setNormal_0();
        }
        this.setAllowsChildren_1(false);
        this.setTime_1(120);
        this.keyboardActionScriptInputJPanel = ::KeyboardActionScriptInputJPanel().jinit_KeyboardActionScriptInputJPanel_1(this);
        return this;
    }
    

    function getDelayBetweenKeys_0() {
        return this.delayBetweenKeys;
    }
    

    function setDelayBetweenKeys_1(delayBetweenKeys) {
        this.delayBetweenKeys = delayBetweenKeys;
    }
    

    function isPress_0() {
        return this.press;
    }
    

    function setPress_1(press) {
        this.press = press;
    }
    

    function isRelease_0() {
        return this.release;
    }
    

    function setRelease_1(release) {
        this.release = release;
    }
    

    function isNormal_0() {
        return (this.isRelease_0() && this.isPress_0());
    }
    

    function setNormal_0() {
        this.setPress_1(true);
        this.setRelease_1(true);
    }
    

    function getKeyArray_0() {
        return this.keyArray;
    }
    

    function setKeyArray_1(keyArray) {
        if ((keyArray != null)) {
            this.logUtil.putF_3((::CommonLabels.getInstance_0().START + ::jstr(keyArray.len())), this, "setKeyArray");
        }
        this.keyArray = keyArray;
    }
    

    function showDialog_0() {
        this.keyboardActionScriptInputJPanel.getKeyActionJDialog_0().setVisible_1(true);
    }
    

    function getText_0() {
        return this.getText_1(this.getKeyArray_0());
    }
    

    function setText_1(text) {
        this.logUtil.putF_3((::CommonLabels.getInstance_0().START + text), this, "setText");
        local integerArray = this.integerArrayValue_1(text);
        this.setKeyArray_1(integerArray);
    }
    

    function getText_1(integerArray) {
        local index = 0;
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        while ((index < integerArray.len())) {
            local nextInteger = integerArray[index];
            if (::KeyUtil.isNormallyDisplayed_1(nextInteger)) {
                stringBuffer.append_1(::KeyEvent.getKeyText_1(nextInteger));
            } else {
                stringBuffer.append_1((("&#" + ::jstr(nextInteger)) + ";"));
            }
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function integerArrayValue_1(text) {
        this.logUtil.putF_3((::CommonLabels.getInstance_0().START + text), this, "integerArrayValue");
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local index = 0;
        while ((index < ::jcall(text, "length_0"))) {
            local aChar = ::jcall(text, "charAt_1", index);
            if ((aChar == '&')) {
                if ((::jcall(text, "charAt_1", ::jint(index + 1)) == '#')) {
                    local endIndex = ::jcall(text, "indexOf_2", ';', ::jint(index + 1));
                    if ((endIndex != ::jint(-1))) {
                        local nextCharString = ::jcall(text, "substring_2", ::jint(index + 2), endIndex);
                        this.logUtil.putF_3(((::CommonLabels.getInstance_0().NEXT + " Char String: ") + nextCharString), this, "integerArrayValue");
                        vector.add_1(::Integer.valueOf_1(::jcall(nextCharString, "substring_2", index, ::jcall(nextCharString, "length_0"))));
                        index = ::jint(::jint(index + ::jcall(nextCharString, "length_0")) + 3);
                        continue;
                    }
                }
            }
            vector.add_1(::KeySingletonFactory.getHashtable_0().get_1(::String.valueOf_1((aChar).tochar())));
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        local integerArray = vector.toArrayType_1(::jnewarray(vector.size_0(), null));
        return integerArray;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        for (local index = 0; (index < this.getKeyArray_0().len()); index++) {
            hashMap.put_2((::KeyboardActionScriptInputData.staticGet_KEY() + ::jstr(index)), ::Integer.toString_1(this.getKeyArray_0()[index]));
        }
        hashMap.put_2(::KeyboardActionScriptInputData.staticGet_DELAY_BETWEEN_KEYS(), ::Integer.toString_1(this.getDelayBetweenKeys_0()));
        hashMap.put_2(::KeyboardActionScriptInputData.staticGet_PRESS(), ::Boolean.toString_1(this.isPress_0()));
        hashMap.put_2(::KeyboardActionScriptInputData.staticGet_RELEASE(), ::Boolean.toString_1(this.isRelease_0()));
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::BasicProfileActionScriptInput.toXmlNode_1.call(this, document);
        node.appendChild_1(::ModDomHelper.createNodeWithValueNodes_3(document, ::KeyboardActionScriptInputData.staticGet_NAME(), this.toHashMap_0()));
        return node;
    }
    

    function process_1(frame) {
        ::KeyboardInputAutomationProcessor.process_1(this);
    }
    

    function log_0() {
        this.logUtil.putF_3(this.toString_0(), this, "log");
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::BasicProfileActionScriptInput.toString_0.call(this));
        stringBuffer.append_1(" Text: ");
        stringBuffer.append_1(this.getText_0());
        stringBuffer.append_1(" isPress: ");
        stringBuffer.appendboolean_1(this.isPress_0());
        stringBuffer.append_1(" isRelease: ");
        stringBuffer.appendboolean_1(this.isRelease_0());
        stringBuffer.append_1(" Between Key Delay: ");
        stringBuffer.appendint_1(this.getDelayBetweenKeys_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


