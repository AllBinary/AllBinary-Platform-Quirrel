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

::GenericProfileActions <- class(::JObject) {
    static jclassname = "GenericProfileActions";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " DomNodeInterface DomDocumentMappingInterface ";
    static jclinitstate = [0, "GenericProfileActions"];
    logUtil = null;
    commonFileStrings = null;
    name = null;
    genericProfileActionsJPanel = null;
    actionsDefaultListModelHelper = null;
    hashMap = null;

    function initFields_GenericProfileActions() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonFileStrings = ::CommonDataFileStrings.getInstance_0();
        ;
        ;
        ;
        ;
    }
    function staticGet_DEFAULT_PROFILE_ACTIONS_PATH() {
        if (::GenericProfileActions.jclinitstate[0] != 3) {
            ::jclinit(::GenericProfileActions);
            if (!("GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH" in ::jstatic)) {
                ::jstatic["GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH"] <- null;
                ::jstatic["GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH"] <- (::GenericProfiles.staticGet_DEFAULT_PROFILES_PATH() + "actions/");
            }
        }
        return ::jstatic["GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH"];
    }
    function staticSet_DEFAULT_PROFILE_ACTIONS_PATH(value) {
        if (::GenericProfileActions.jclinitstate[0] != 3) ::jclinit(::GenericProfileActions);
        ::jstatic["GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GenericProfileActions, ["DEFAULT_PROFILE_ACTIONS_PATH"]);
    }
    

    function jinit_GenericProfileActions_2(genericProfileActionsJPanel, name) {
        if (::GenericProfileActions.jclinitstate[0] != 3) ::jclinit(::GenericProfileActions);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileActions();
        this.setName_1(name);
        this.init_1(genericProfileActionsJPanel);
        this.load_0();
        return this;
    }
    

    // jquirrel overload: GenericProfileActionsJPanel AbPath String
    function jinit_GenericProfileActions_3_jo1(genericProfileActionsJPanel, abPath, name) {
        if (::GenericProfileActions.jclinitstate[0] != 3) ::jclinit(::GenericProfileActions);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileActions();
        this.setName_1(name);
        this.init_1(genericProfileActionsJPanel);
        this.load_0();
        return this;
    }
    

    // jquirrel overload: GenericProfileActionsJPanel FileInputStream String
    function jinit_GenericProfileActions_3_jo2(genericProfileActionsJPanel, fileInputStream, name) {
        if (::GenericProfileActions.jclinitstate[0] != 3) ::jclinit(::GenericProfileActions);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileActions();
        this.setName_1(name);
        this.init_1(genericProfileActionsJPanel);
        this.fileInit_1(fileInputStream);
        return this;
    }

    // Quirrel: Java overloads of jinit_GenericProfileActions_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_GenericProfileActions_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "GenericProfileActionsJPanel AbPath String")) return this.jinit_GenericProfileActions_3_jo1(jarg0, jarg1, jarg2);
        return this.jinit_GenericProfileActions_3_jo2(jarg0, jarg1, jarg2);
    }
    

    function init_1(genericProfileActionsJPanel) {
        this.setGenericProfileActionsJPanel_1(genericProfileActionsJPanel);
        this.actionsDefaultListModelHelper = ::DefaultListModelHelper().jinit_DefaultListModelHelper_0();
        this.setHashMap_1(::HashMap().jinit_HashMap_0());
    }
    

    function save_0() {
        local idFile = ::FileOutputStream().jinit_FileOutputStream_1(((::GenericProfileActions.staticGet_DEFAULT_PROFILE_ACTIONS_PATH() + this.getName_0()) + this.commonFileStrings._XML));
        local idOutData = ::DataOutputStream().jinit_DataOutputStream_1(idFile);
        idOutData.writeBytes_1(::XmlDocumentHelper.toString_1(this.toXmlDoc_0()));
    }
    

    function getFile_1(name) {
        local fileName = ((::GenericProfileActions.staticGet_DEFAULT_PROFILE_ACTIONS_PATH() + name) + this.commonFileStrings._XML);
        return ::File().jinit_File_1(fileName);
    }
    

    function load_0() {
        local file = this.getFile_1(this.getName_0());
        if (file.isFile_0()) {
            local idFile = ::FileInputStream().jinit_FileInputStream_1(file);
            this.fileInit_1(idFile);
        } else {
            this.logUtil.putF_3(("No Profile: " + ::jstr(file.getAbsolutePath_0())), this, "Contructor");
        }
    }
    

    function fileInit_1(fileInputStream) {
        local bytes = ::jnewarray(100000, 0);
        local length = fileInputStream.read_1(bytes);
        local data = ::jnewstring(bytes);
        local endIndex = ::jcall(data, "lastIndexOf_1", '>');
        local document = ::DomDocumentHelper.create_1(::jcall(data, "substring_2", 0, ::jint(endIndex + 1)));
        local nameNodeList = document.getElementsByTagName_1(::GenericProfileActionsData.staticGet_NAME());
        this.logUtil.putF_3(("Number Of Profiles Specified: " + ::jstr(nameNodeList.getLength_0())), this, "Contructor");
        for (local index = 0; (index < nameNodeList.getLength_0()); index++) {
            local node = nameNodeList.item_1(index);
            local nodeList = node.getChildNodes_0();
            if ((nodeList != null)) {
                this.initActions_1(nodeList);
            } else {
                throw ::Exception().jinit_Exception_1((::GenericProfileActionData.staticGet_NAME() + " Name Node Node Children"));
            }
        }
        this.logUtil.putF_3((("Loaded: " + ::jstr(this.getHashMap_0().size_0())) + " Configuration Profile Action(s)"), this, "Contructor");
        this.getDefaultListModelHelper_0().initDefaultModelList_0();
    }
    

    function initActions_1(nodeList) {
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local actionNode = nodeList.item_1(index);
            if ((actionNode != null)) {
                local genericConfigurationProfileAction = ::GenericProfileAction().jinit_GenericProfileAction_2(this.getGenericProfileActionsJPanel_0().getGenericProfileActionJPanel_0(), actionNode);
                this.getHashMap_0().put_2(::jcall(genericConfigurationProfileAction, "getName_0"), genericConfigurationProfileAction);
                this.getDefaultListModelHelper_0().add_1(::jcall(genericConfigurationProfileAction, "getName_0"));
            } else {
                throw ::Exception().jinit_Exception_1((::GenericProfileActionData.staticGet_NAME() + " Node Null"));
            }
        }
    }
    

    function getDefaultListModelHelper_0() {
        return this.actionsDefaultListModelHelper;
    }
    

    function getAction_1(string) {
        return this.getHashMap_0().get_1(string);
    }
    

    function add_1(name) {
        local genericProfileAction = ::GenericProfileAction().jinit_GenericProfileAction_1(name);
        this.getHashMap_0().put_2(::jcall(genericProfileAction, "getName_0"), genericProfileAction);
        this.getDefaultListModelHelper_0().add_1(::jcall(genericProfileAction, "getName_0"));
        this.getDefaultListModelHelper_0().initDefaultModelList_0();
        this.save_0();
    }
    

    function remove_1(name) {
        this.getHashMap_0().remove_1(name);
        this.getDefaultListModelHelper_0().remove_1(name);
        this.getDefaultListModelHelper_0().initDefaultModelList_0();
        this.save_0();
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::GenericProfileActionsData.staticGet_NAME());
        local set = this.getHashMap_0().keySet_0();
        local actionNameArray = set.toArray_0();
        local size = actionNameArray.len();
        for (local index = 0; (index < size); index++) {
            local nextActionName = actionNameArray[index];
            local nextGenericProfileAction = this.getAction_1(nextActionName);
            node.appendChild_1(nextGenericProfileAction.toXmlNode_1(document));
        }
        return node;
    }
    

    function toXmlDoc_0() {
        local document = ::DomDocumentHelper.create_0();
        local node = this.toXmlNode_1(document);
        document.appendChild_1(node);
        return document;
    }
    

    function getGenericProfileActionsJPanel_0() {
        return this.genericProfileActionsJPanel;
    }
    

    function setGenericProfileActionsJPanel_1(genericProfileActionsJPanel) {
        this.genericProfileActionsJPanel = genericProfileActionsJPanel;
    }
    

    function getHashMap_0() {
        return this.hashMap;
    }
    

    function setHashMap_1(hashMap) {
        this.hashMap = hashMap;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
    }
}


