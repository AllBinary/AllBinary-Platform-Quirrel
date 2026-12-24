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
// package org.allbinary.logic.visual.transform.info.data

::TransformInfoDataData <- class(::JObject) {
    static jclassname = "TransformInfoDataData";
    static jpackage = "org.allbinary.logic.visual.transform.info.data";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfoDataData"];
    UNCRYPTED_EXTENSION = null;
    ENCRYPTED_EXTENSION = null;

    function initFields_TransformInfoDataData() {
        this.UNCRYPTED_EXTENSION = ::CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION;
        this.ENCRYPTED_EXTENSION = ::CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION;
    }
    function staticGet_instance() {
        if (::TransformInfoDataData.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoDataData);
            if (!("TransformInfoDataData.instance" in ::jstatic)) {
                ::jstatic["TransformInfoDataData.instance"] <- null;
                ::jstatic["TransformInfoDataData.instance"] <- ::TransformInfoDataData().jinit_TransformInfoDataData_0();
            }
        }
        return ::jstatic["TransformInfoDataData.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoDataData.jclinitstate[0] != 3) ::jclinit(::TransformInfoDataData);
        ::jstatic["TransformInfoDataData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoDataData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoDataData.staticGet_instance();
    }
    

    function jinit_TransformInfoDataData_0() {
        if (::TransformInfoDataData.jclinitstate[0] != 3) ::jclinit(::TransformInfoDataData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoDataData();
        return this;
    }
}


