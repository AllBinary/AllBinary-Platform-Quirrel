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

::GenericProfileDataWorkerType <- class(::JObject) {
    static jclassname = "GenericProfileDataWorkerType";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile";
    static jinterfaces = " GenericProfileDataWorkerTypeInterface ";
    static jclinitstate = [0, "GenericProfileDataWorkerType"];
    name = null;

    function initFields_GenericProfileDataWorkerType() {
        ;
    }
    function staticGet_hashMap() {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) {
            ::jclinit(::GenericProfileDataWorkerType);
            if (!("GenericProfileDataWorkerType.hashMap" in ::jstatic)) {
                ::jstatic["GenericProfileDataWorkerType.hashMap"] <- null;
                ::jstatic["GenericProfileDataWorkerType.hashMap"] <- ::StdUtil.getInstance_0().createHashMap_0();
            }
        }
        return ::jstatic["GenericProfileDataWorkerType.hashMap"];
    }
    function staticSet_hashMap(value) {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) ::jclinit(::GenericProfileDataWorkerType);
        ::jstatic["GenericProfileDataWorkerType.hashMap"] <- value;
        return value;
    };
    function staticGet_SAVED_CAPTURE() {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) {
            ::jclinit(::GenericProfileDataWorkerType);
            if (!("GenericProfileDataWorkerType.SAVED_CAPTURE" in ::jstatic)) {
                ::jstatic["GenericProfileDataWorkerType.SAVED_CAPTURE"] <- null;
                ::jstatic["GenericProfileDataWorkerType.SAVED_CAPTURE"] <- ::SavedCaptureGenericProfileDataWorkerType.staticGet_SAVED_CAPTURE();
            }
        }
        return ::jstatic["GenericProfileDataWorkerType.SAVED_CAPTURE"];
    }
    function staticSet_SAVED_CAPTURE(value) {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) ::jclinit(::GenericProfileDataWorkerType);
        ::jstatic["GenericProfileDataWorkerType.SAVED_CAPTURE"] <- value;
        return value;
    };
    function staticGet_SCREEN_CAPTURE() {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) {
            ::jclinit(::GenericProfileDataWorkerType);
            if (!("GenericProfileDataWorkerType.SCREEN_CAPTURE" in ::jstatic)) {
                ::jstatic["GenericProfileDataWorkerType.SCREEN_CAPTURE"] <- null;
                ::jstatic["GenericProfileDataWorkerType.SCREEN_CAPTURE"] <- ::GenericProfileDataWorkerType().jinit_GenericProfileDataWorkerType_1(("Screen " + ::jcall(::InputImageType.staticGet_CAPTURE(), "getName_0")));
            }
        }
        return ::jstatic["GenericProfileDataWorkerType.SCREEN_CAPTURE"];
    }
    function staticSet_SCREEN_CAPTURE(value) {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) ::jclinit(::GenericProfileDataWorkerType);
        ::jstatic["GenericProfileDataWorkerType.SCREEN_CAPTURE"] <- value;
        return value;
    };
    function staticGet_COMPARISON() {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) {
            ::jclinit(::GenericProfileDataWorkerType);
            if (!("GenericProfileDataWorkerType.COMPARISON" in ::jstatic)) {
                ::jstatic["GenericProfileDataWorkerType.COMPARISON"] <- null;
                ::jstatic["GenericProfileDataWorkerType.COMPARISON"] <- ::GenericProfileDataWorkerType().jinit_GenericProfileDataWorkerType_1(::jcall(::InputImageType.staticGet_COMPARISON(), "getName_0"));
            }
        }
        return ::jstatic["GenericProfileDataWorkerType.COMPARISON"];
    }
    function staticSet_COMPARISON(value) {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) ::jclinit(::GenericProfileDataWorkerType);
        ::jstatic["GenericProfileDataWorkerType.COMPARISON"] <- value;
        return value;
    };
    function staticGet_MOTION() {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) {
            ::jclinit(::GenericProfileDataWorkerType);
            if (!("GenericProfileDataWorkerType.MOTION" in ::jstatic)) {
                ::jstatic["GenericProfileDataWorkerType.MOTION"] <- null;
                ::jstatic["GenericProfileDataWorkerType.MOTION"] <- ::GenericProfileDataWorkerType().jinit_GenericProfileDataWorkerType_1(::jcall(::InputImageType.staticGet_MOTION(), "getName_0"));
            }
        }
        return ::jstatic["GenericProfileDataWorkerType.MOTION"];
    }
    function staticSet_MOTION(value) {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) ::jclinit(::GenericProfileDataWorkerType);
        ::jstatic["GenericProfileDataWorkerType.MOTION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GenericProfileDataWorkerType, ["hashMap", "SAVED_CAPTURE", "SCREEN_CAPTURE", "COMPARISON", "MOTION"]);
    }
    

    function jinit_GenericProfileDataWorkerType_1(name) {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) ::jclinit(::GenericProfileDataWorkerType);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileDataWorkerType();
        this.setName_1(name);
        ::GenericProfileDataWorkerType.staticGet_hashMap().put_2(this.getName_0(), this);
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function toXmlNode_1(document) {
        local node = ::ModDomHelper.createTextNode_3(document, ::GenericProfileDataWorkerData.staticGet_NAME(), this.name);
        return node;
    }
    

    function toString_0() {
        return ("GenericProfileDataWorkerType: " + this.getName_0());
    }
    

    function getInstance_1(node) {
        if (::GenericProfileDataWorkerType.jclinitstate[0] != 3) ::jclinit(::GenericProfileDataWorkerType);
        local name = ::DomNodeHelper.getTextNodeValue_1(node);
        return ::GenericProfileDataWorkerType.staticGet_hashMap().get_1(name);
    }
}


