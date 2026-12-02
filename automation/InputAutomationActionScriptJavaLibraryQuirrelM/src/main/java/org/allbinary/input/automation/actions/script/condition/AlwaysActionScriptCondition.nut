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

::AlwaysActionScriptCondition <- class(::BasicProfileActionScriptCondition) {
    static jclassname = "AlwaysActionScriptCondition";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " AlwaysActionScriptConditionInterface ";
    logUtil = null;
    alwaysActionScriptConditionJPanel = null;
    isOn = false;

    function initFields_AlwaysActionScriptCondition() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.alwaysActionScriptConditionJPanel = null;
        this.isOn = false;
    }
    function staticGet_NAME() {
        if (!("AlwaysActionScriptCondition.NAME" in ::jstatic)) {
            ::jstatic["AlwaysActionScriptCondition.NAME"] <- null;
            ::jstatic["AlwaysActionScriptCondition.NAME"] <- "Always On/Off";
        }
        return ::jstatic["AlwaysActionScriptCondition.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["AlwaysActionScriptCondition.NAME"] <- value;
        return value;
    };
    

    function jinit_AlwaysActionScriptCondition_1(node) {
        ::BasicProfileActionScriptCondition.jinit_BasicProfileActionScriptCondition_2.call(this, ::AlwaysActionScriptCondition.staticGet_NAME(), node);
        this.initFields_AlwaysActionScriptCondition();
        local actionNode = ::DomSearchHelper.getNode_2(::AlwaysActionScriptConditionData.staticGet_NAME(), node.getChildNodes_0());
        if ((actionNode != null)) {
            local nodeList = actionNode.getChildNodes_0();
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                local childNode = nodeList.item_1(index);
                if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::AlwaysActionScriptConditionData.staticGet_IS_ON()) == 0)) {
                    local booleanString = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.setIsOn_1(::jcall(booleanString, "booleanValue_0"));
                } else {
                    throw ::Exception().jinit_Exception_1("Action Script Condition Unknown Node");
                }
            }
        } else {
            throw ::Exception().jinit_Exception_1("Action Script Condition Node Null");
        }
        this.init_0();
        return this;
    }
    

    function jinit_AlwaysActionScriptCondition_0() {
        ::BasicProfileActionScriptCondition.jinit_BasicProfileActionScriptCondition_1.call(this, ::AlwaysActionScriptCondition.staticGet_NAME());
        this.initFields_AlwaysActionScriptCondition();
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.alwaysActionScriptConditionJPanel = ::AlwaysActionScriptConditionJPanel().jinit_AlwaysActionScriptConditionJPanel_1(this);
    }
    

    function isIsOn_0() {
        return this.isOn;
    }
    

    function setIsOn_1(isOn) {
        this.isOn = isOn;
    }
    

    function showDialog_0() {
        this.alwaysActionScriptConditionJPanel.getAlwaysActionJDialog_0().setVisible_1(true);
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::AlwaysActionScriptConditionData.staticGet_IS_ON(), ::Boolean.toString_1(this.isIsOn_0()));
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::BasicProfileActionScriptCondition.toXmlNode_1.call(this, document);
        node.appendChild_1(::ModDomHelper.createNodeWithValueNodes_3(document, ::AlwaysActionScriptConditionData.staticGet_NAME(), this.toHashMap_0()));
        return node;
    }
    

    function shouldProcess_1(frame) {
        if (this.isIsOn_0()) {
            return ::BasicProfileActionScriptCondition.shouldProcess_1.call(this, frame);
        }
        return false;
    }
    

    function log_0() {
        this.logUtil.putF_3(("Is On: " + ::jstr(this.isIsOn_0())), this, "log");
    }
}


