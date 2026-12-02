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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions

::GenericProfileAction <- class(::JObject) {
    static jclassname = "GenericProfileAction";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    name = null;
    genericProfileActionScript = null;
    genericProfileActionJPanel = null;

    function initFields_GenericProfileAction() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.genericProfileActionScript = null;
        this.genericProfileActionJPanel = null;
    }
    

    function jinit_GenericProfileAction_2(genericProfileActionJPanel, node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileAction();
        local actionNameNode = ::DomSearchHelper.getNode_2(::GenericProfileActionData.staticGet_NAME(), node.getChildNodes_0());
        if ((actionNameNode != null)) {
            this.name = ::DomNodeHelper.getTextNodeValue_1(actionNameNode);
        } else {
            throw ::Exception().jinit_Exception_1("Profile Action Name Node Null");
        }
        this.setGenericProfileActionScript_1(::GenericProfileActionScript().jinit_GenericProfileActionScript_2(this.genericProfileActionJPanel, node));
        return this;
    }
    

    function jinit_GenericProfileAction_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileAction();
        this.name = name;
        this.setGenericProfileActionScript_1(::GenericProfileActionScript().jinit_GenericProfileActionScript_1(this.genericProfileActionJPanel));
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::GenericProfileActionData.staticGet_NAME(), this.name);
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::ModDomHelper.createNodeWithValueNodes_3(document, ::GenericProfileActionData.staticGet_NAME(), this.toHashMap_0());
        node.appendChild_1(this.getGenericProfileActionScript_0().toXmlNode_1(document));
        return node;
    }
    

    function getGenericProfileActionScript_0() {
        return this.genericProfileActionScript;
    }
    

    function setGenericProfileActionScript_1(genericProfileActionScript) {
        this.genericProfileActionScript = genericProfileActionScript;
    }
}


