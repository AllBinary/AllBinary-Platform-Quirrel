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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

::GenericProfileActionScript <- class(::DefaultMutableTreeNode) {
    static jclassname = "GenericProfileActionScript";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script";
    static jinterfaces = " ProfileActionScriptNodeInterface ";
    logUtil = null;
    commonStrings = null;
    genericProfileActionJPanel = null;
    profileActionConditionInterfaceVector = null;

    function initFields_GenericProfileActionScript() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.profileActionConditionInterfaceVector = null;
    }
    function staticGet_NAME() {
        if (!("GenericProfileActionScript.NAME" in ::jstatic)) {
            ::jstatic["GenericProfileActionScript.NAME"] <- null;
            ::jstatic["GenericProfileActionScript.NAME"] <- "Root";
        }
        return ::jstatic["GenericProfileActionScript.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfileActionScript.NAME"] <- value;
        return value;
    };
    

    function jinit_GenericProfileActionScript_2(genericProfileActionJPanel, node) {
        ::DefaultMutableTreeNode.jinit_DefaultMutableTreeNode_1.call(this, ::GenericProfileActionScript.staticGet_NAME());
        this.initFields_GenericProfileActionScript();
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.setProfileActionConditionInterfaceVector_1(::BasicArrayListD().jinit_BasicArrayListD_0());
        local actionScriptNode = ::DomSearchHelper.getNode_2(::GenericProfileActionData.staticGet_SCRIPT(), node.getChildNodes_0());
        if ((actionScriptNode != null)) {
            local nodeList = actionScriptNode.getChildNodes_0();
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                local actionConditionNode = nodeList.item_1(index);
                if ((actionConditionNode.getNodeType_0() == ::Node.staticGet_ELEMENT_NODE())) {
                    this.addCondition_1(::ProfileActionScriptConditionFactory.getInstance_1(actionConditionNode));
                }
            }
        } else {
            throw ::Exception().jinit_Exception_1("Profile Action Script Node Null");
        }
        return this;
    }
    

    function jinit_GenericProfileActionScript_1(genericProfileActionJPanel) {
        ::DefaultMutableTreeNode.jinit_DefaultMutableTreeNode_0.call(this);
        this.initFields_GenericProfileActionScript();
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.setProfileActionConditionInterfaceVector_1(::BasicArrayListD().jinit_BasicArrayListD_0());
        return this;
    }
    

    function addCondition_1(profileActionScriptNodeInterface) {
        this.logUtil.putF_3(this.commonStrings.START, this, "addCondition");
        this.getProfileActionConditionInterfaceVector_0().add_1(profileActionScriptNodeInterface);
        this.add_1(profileActionScriptNodeInterface);
    }
    

    function removeCondition_1(profileActionScriptNodeInterface) {
        this.logUtil.putF_3(this.commonStrings.START, this, "removeCondition");
        this.getProfileActionConditionInterfaceVector_0().remove_1(profileActionScriptNodeInterface);
        this.remove_1(profileActionScriptNodeInterface);
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function getProfileActionConditionInterfaceVector_0() {
        return this.profileActionConditionInterfaceVector;
    }
    

    function setProfileActionConditionInterfaceVector_1(profileActionConditionInterfaceVector) {
        this.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::GenericProfileActionData.staticGet_SCRIPT());
        local vector = this.getProfileActionConditionInterfaceVector_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local profileActionConditionInterface = vector.get_1(index);
            node.appendChild_1(profileActionConditionInterface.toXmlNode_1(document));
        }
        return node;
    }
}


