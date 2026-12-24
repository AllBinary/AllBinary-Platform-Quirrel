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

::GenericProfiles <- class(::JObject) {
    static jclassname = "GenericProfiles";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile";
    static jinterfaces = " DomNodeInterface DomDocumentMappingInterface ";
    static jclinitstate = [0, "GenericProfiles"];
    logUtil = null;
    hashMap = null;
    profilesDefaultListModelHelper = null;
    fileName = null;

    function initFields_GenericProfiles() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
    }
    function staticGet_DEFAULT_PROFILES_PATH() {
        if (!("GenericProfiles.DEFAULT_PROFILES_PATH" in ::jstatic)) ::jstatic["GenericProfiles.DEFAULT_PROFILES_PATH"] <- "./modules/configs/profiles/";
        return ::jstatic["GenericProfiles.DEFAULT_PROFILES_PATH"];
    }
    function staticSet_DEFAULT_PROFILES_PATH(value) {
        if (::GenericProfiles.jclinitstate[0] != 3) ::jclinit(::GenericProfiles);
        ::jstatic["GenericProfiles.DEFAULT_PROFILES_PATH"] <- value;
        return value;
    };
    function staticGet_DEFAULT_PROFILE_ACTIONS_PATH() {
        if (::GenericProfiles.jclinitstate[0] != 3) {
            ::jclinit(::GenericProfiles);
            if (!("GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH" in ::jstatic)) {
                ::jstatic["GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH"] <- null;
                ::jstatic["GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH"] <- (::GenericProfiles.staticGet_DEFAULT_PROFILES_PATH() + "actions/");
            }
        }
        return ::jstatic["GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH"];
    }
    function staticSet_DEFAULT_PROFILE_ACTIONS_PATH(value) {
        if (::GenericProfiles.jclinitstate[0] != 3) ::jclinit(::GenericProfiles);
        ::jstatic["GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH"] <- value;
        return value;
    };
    function staticGet_DEFAULT_FILE() {
        if (::GenericProfiles.jclinitstate[0] != 3) {
            ::jclinit(::GenericProfiles);
            if (!("GenericProfiles.DEFAULT_FILE" in ::jstatic)) {
                ::jstatic["GenericProfiles.DEFAULT_FILE"] <- null;
                ::jstatic["GenericProfiles.DEFAULT_FILE"] <- (::GenericProfiles.staticGet_DEFAULT_PROFILES_PATH() + "profiles.xml");
            }
        }
        return ::jstatic["GenericProfiles.DEFAULT_FILE"];
    }
    function staticSet_DEFAULT_FILE(value) {
        if (::GenericProfiles.jclinitstate[0] != 3) ::jclinit(::GenericProfiles);
        ::jstatic["GenericProfiles.DEFAULT_FILE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GenericProfiles, ["DEFAULT_PROFILES_PATH", "DEFAULT_PROFILE_ACTIONS_PATH", "DEFAULT_FILE"]);
    }
    

    function jinit_GenericProfiles_1(fileName) {
        if (::GenericProfiles.jclinitstate[0] != 3) ::jclinit(::GenericProfiles);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfiles();
        this.fileName = fileName;
        this.profilesDefaultListModelHelper = ::DefaultListModelHelper().jinit_DefaultListModelHelper_0();
        this.hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        if (::File().jinit_File_1(fileName).isFile_0()) {
            local bytes = ::jnewarray(100000, 0);
            local idFile = ::FileInputStream().jinit_FileInputStream_1(fileName);
            local length = idFile.read_1(bytes);
            local data = ::jnewstring(bytes);
            local endIndex = ::jcall(data, "lastIndexOf_1", '>');
            local document = ::DomDocumentHelper.create_1(::jcall(data, "substring_2", 0, ::jint(endIndex + 1)));
            local nodeList = document.getElementsByTagName_1(::GenericProfilesData.staticGet_NAME());
            this.logUtil.putF_3(("Number Of Profiles Specified: " + ::jstr(nodeList.getLength_0())), this, "Contructor");
            if ((nodeList != null)) {
                this.initProfiles_1(nodeList.item_1(0));
            } else {
                throw ::Exception().jinit_Exception_1((::GenericProfileActionData.staticGet_NAME() + " Name Node Node Children"));
            }
            this.logUtil.putF_3((("Loaded: " + ::jstr(this.hashMap.size_0())) + " Configuration Profile Actions"), this, "Contructor");
        } else {
            this.logUtil.putF_3(("No Generic Profile: " + fileName), this, "Contructor");
        }
        this.getDefaultListModelHelper_0().initDefaultModelList_0();
        return this;
    }
    

    function initProfiles_1(node) {
        local nodeList = node.getChildNodes_0();
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local profileNameNode = nodeList.item_1(index);
            if ((::jcall(profileNameNode.getNodeName_0(), "compareTo_1", ::GenericProfileData.staticGet_NAME()) == 0)) {
                local genericProfile = ::GenericProfile().jinit_GenericProfile_1(profileNameNode);
                this.hashMap.put_2(::jcall(genericProfile, "getName_0"), genericProfile);
                this.getDefaultListModelHelper_0().add_1(::jcall(genericProfile, "getName_0"));
            }
        }
    }
    

    function getDefaultListModelHelper_0() {
        return this.profilesDefaultListModelHelper;
    }
    

    function get_1(name) {
        local genericProfile = this.hashMap.get_1(name);
        if ((genericProfile == null)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(((("No Generic Profile Named: " + name) + " availability was: ") + ::jstr(this.hashMap)), this, commonStrings.GET);
        }
        return genericProfile;
    }
    

    function add_1(name) {
        this.hashMap.put_2(name, ::GenericProfile().jinit_GenericProfile_1(name));
        this.getDefaultListModelHelper_0().add_1(name);
        this.getDefaultListModelHelper_0().initDefaultModelList_0();
        this.save_0();
    }
    

    function remove_1(name) {
        this.hashMap.remove_1(name);
        this.getDefaultListModelHelper_0().remove_1(name);
        this.getDefaultListModelHelper_0().initDefaultModelList_0();
        this.save_0();
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::GenericProfilesData.staticGet_NAME());
        local set = this.hashMap.keySet_0();
        local nameArray = set.toArray_0();
        local size = nameArray.len();
        for (local index = 0; (index < size); index++) {
            local genericProfile = this.hashMap.get_1(nameArray[index]);
            node.appendChild_1(genericProfile.toXmlNode_1(document));
        }
        return node;
    }
    

    function toXmlDoc_0() {
        local document = ::DomDocumentHelper.create_0();
        local node = this.toXmlNode_1(document);
        document.appendChild_1(node);
        return document;
    }
    

    function save_0() {
        local idFile = ::FileOutputStream().jinit_FileOutputStream_1(this.fileName);
        local idOutData = ::DataOutputStream().jinit_DataOutputStream_1(idFile);
        local documentString = ::XmlDocumentHelper.toString_1(this.toXmlDoc_0());
        idOutData.writeBytes_1(documentString);
    }
}


