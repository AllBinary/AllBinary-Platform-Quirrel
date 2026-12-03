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
// package org.allbinary.input.automation.module.generic.configuration.profile

::GenericProfile <- class(::JObject) {
    static jclassname = "GenericProfile";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile";
    static jinterfaces = " ";
    logUtil = null;
    name = null;
    vector = null;
    genericProfileActions = null;

    function initFields_GenericProfile() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.name = null;
        ;
        this.genericProfileActions = null;
    }
    

    // jquirrel overload: Node
    function jinit_GenericProfile_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfile();
        this.setName_1(::DomNodeHelper.getTextNodeValue_1(node));
        this.vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local nodeList = node.getChildNodes_0();
        this.logUtil.putF_3(((("Name: " + this.getName_0()) + " Child Nodes: ") + ::jstr(nodeList.getLength_0())), this, "Contructor");
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local profileNode = nodeList.item_1(index);
            if ((::jcall(profileNode.getNodeName_0(), "compareTo_1", ::GenericProfileDataWorkerData.staticGet_NAME()) == 0)) {
                local genericProfileDataWorkerType = ::GenericProfileDataWorkerType.getInstance_1(profileNode);
                this.logUtil.putF_3(("Adding GenericProfileDataWorkerType: " + ::jcall(genericProfileDataWorkerType, "toString_0")), this, "Contructor");
                this.vector.add_1(genericProfileDataWorkerType);
            }
        }
        return this;
    }
    

    // jquirrel overload: String
    function jinit_GenericProfile_1_jo2(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfile();
        this.setName_1(name);
        this.vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }

    // Quirrel: Java overloads of jinit_GenericProfile_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_GenericProfile_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_GenericProfile_1_jo1(jarg0);
        return this.jinit_GenericProfile_1_jo2(jarg0);
    }
    

    function getGenericProfileDataWorkerTypeVector_0() {
        return this.vector;
    }
    

    function add_1(genericProfileDataWorkerType) {
        if (!::jcall(this.vector, "contains_1", genericProfileDataWorkerType)) {
            this.vector.add_1(genericProfileDataWorkerType);
        }
    }
    

    function remove_1(genericProfileDataWorkerType) {
        this.vector.remove_1(genericProfileDataWorkerType);
    }
    

    function toXmlNode_1(document) {
        local node = ::ModDomHelper.createTextNode_3(document, ::GenericProfileData.staticGet_NAME(), this.name);
        local size = this.vector.size_0();
        for (local index = 0; (index < size); index++) {
            local genericProfileDataWorkerType = this.vector.get_1(index);
            node.appendChild_1(genericProfileDataWorkerType.toXmlNode_1(document));
        }
        return node;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getGenericProfileActions_0() {
        return this.genericProfileActions;
    }
    

    function setGenericProfileActions_1(genericProfileActions) {
        this.genericProfileActions = genericProfileActions;
    }
}


