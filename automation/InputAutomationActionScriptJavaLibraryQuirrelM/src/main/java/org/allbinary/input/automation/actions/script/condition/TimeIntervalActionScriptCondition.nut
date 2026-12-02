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

::TimeIntervalActionScriptCondition <- class(::BasicProfileActionScriptCondition) {
    static jclassname = "TimeIntervalActionScriptCondition";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " TimeIntervalActionScriptConditionInterface ";
    logUtil = null;
    timeIntervalActionScriptConditionJPanel = null;
    timeHelper = null;

    function initFields_TimeIntervalActionScriptCondition() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.timeIntervalActionScriptConditionJPanel = null;
        this.timeHelper = null;
    }
    function staticGet_NAME() {
        if (!("TimeIntervalActionScriptCondition.NAME" in ::jstatic)) {
            ::jstatic["TimeIntervalActionScriptCondition.NAME"] <- null;
            ::jstatic["TimeIntervalActionScriptCondition.NAME"] <- "Time Interval";
        }
        return ::jstatic["TimeIntervalActionScriptCondition.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["TimeIntervalActionScriptCondition.NAME"] <- value;
        return value;
    };
    

    function jinit_TimeIntervalActionScriptCondition_1(node) {
        ::BasicProfileActionScriptCondition.jinit_BasicProfileActionScriptCondition_2.call(this, ::TimeIntervalActionScriptCondition.staticGet_NAME(), node);
        this.initFields_TimeIntervalActionScriptCondition();
        local actionNode = ::DomSearchHelper.getNode_2(::TimeIntervalActionScriptConditionData.staticGet_NAME(), node.getChildNodes_0());
        if ((actionNode != null)) {
            local nodeList = actionNode.getChildNodes_0();
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                local childNode = nodeList.item_1(index);
                if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::TimeIntervalActionScriptConditionData.staticGet_TIME()) == 0)) {
                    local interval = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.setTimeDelayHelper_1(::TimeDelayHelper().jinit_TimeDelayHelper_1(::Integer.valueOf_1(interval)));
                } else {
                    throw ::Exception().jinit_Exception_1("Time Interval Action Script Condition Unknown Node");
                }
            }
        } else {
            throw ::Exception().jinit_Exception_1("Time Interval Action Script Condition Node Null");
        }
        this.init_0();
        return this;
    }
    

    function jinit_TimeIntervalActionScriptCondition_0() {
        ::BasicProfileActionScriptCondition.jinit_BasicProfileActionScriptCondition_1.call(this, ::TimeIntervalActionScriptCondition.staticGet_NAME());
        this.initFields_TimeIntervalActionScriptCondition();
        this.setTimeDelayHelper_1(::TimeDelayHelper().jinit_TimeDelayHelper_1(0));
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.timeIntervalActionScriptConditionJPanel = ::TimeIntervalActionScriptConditionJPanel().jinit_TimeIntervalActionScriptConditionJPanel_1(this);
    }
    

    function showDialog_0() {
        this.timeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog_0().setVisible_1(true);
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::TimeIntervalActionScriptConditionData.staticGet_TIME(), ::Integer.toString_1(this.timeHelper.delay));
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::BasicProfileActionScriptCondition.toXmlNode_1.call(this, document);
        node.appendChild_1(::ModDomHelper.createNodeWithValueNodes_3(document, ::TimeIntervalActionScriptConditionData.staticGet_NAME(), this.toHashMap_0()));
        return node;
    }
    

    function log_0() {
        this.logUtil.putF_3(("Time Interval: " + ::jstr(this.timeHelper.delay)), this, "log");
    }
    

    function getTimeDelayHelper_0() {
        return this.timeHelper;
    }
    

    function setTimeDelayHelper_1(timeHelper) {
        this.timeHelper = timeHelper;
    }
    

    function shouldProcess_1(frame) {
        local timeHelper = this.getTimeDelayHelper_0();
        if (timeHelper.isTimeTNT_0()) {
            timeHelper.setStartTimeTNT_0();
            return ::BasicProfileActionScriptCondition.shouldProcess_1.call(this, frame);
        }
        return false;
    }
}


