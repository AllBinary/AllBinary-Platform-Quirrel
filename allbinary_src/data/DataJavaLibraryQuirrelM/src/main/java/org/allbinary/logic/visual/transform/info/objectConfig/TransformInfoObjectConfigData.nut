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
// package org.allbinary.logic.visual.transform.info.objectConfig

::TransformInfoObjectConfigData <- class(::JObject) {
    static jclassname = "TransformInfoObjectConfigData";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfoObjectConfigData"];
    NAME = null;
    VARKEY = null;
    UNCRYPTED_EXTENSION = null;
    ENCRYPTED_EXTENSION = null;

    function initFields_TransformInfoObjectConfigData() {
        this.NAME = "OBJECTCONFIG_NAME";
        this.VARKEY = "$";
        this.UNCRYPTED_EXTENSION = ::CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION;
        this.ENCRYPTED_EXTENSION = ::CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION;
    }
    function staticGet_instance() {
        if (::TransformInfoObjectConfigData.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoObjectConfigData);
            if (!("TransformInfoObjectConfigData.instance" in ::jstatic)) {
                ::jstatic["TransformInfoObjectConfigData.instance"] <- null;
                ::jstatic["TransformInfoObjectConfigData.instance"] <- ::TransformInfoObjectConfigData().jinit_TransformInfoObjectConfigData_0();
            }
        }
        return ::jstatic["TransformInfoObjectConfigData.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoObjectConfigData.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectConfigData);
        ::jstatic["TransformInfoObjectConfigData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoObjectConfigData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoObjectConfigData.staticGet_instance();
    }
    

    function jinit_TransformInfoObjectConfigData_0() {
        if (::TransformInfoObjectConfigData.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectConfigData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoObjectConfigData();
        return this;
    }
}


