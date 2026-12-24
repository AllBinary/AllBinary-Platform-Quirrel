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
// package org.allbinary.logic.visual.transform.info

::TransformInfosData <- class(::JObject) {
    static jclassname = "TransformInfosData";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfosData"];
    NAME = null;
    GROUP = null;
    ALL = null;
    PREVIEW = null;
    SMALL_PREVIEW = null;

    function initFields_TransformInfosData() {
        this.NAME = "TRANSFORM_INFOS_NAME";
        this.GROUP = "TRANSFORM_INFOS_GROUP";
        this.ALL = "TRANSFORM_INFOS_ALL";
        this.PREVIEW = "TRANSFORM_INFOS_PREVIEW";
        this.SMALL_PREVIEW = "TRANSFORM_INFOS_SMALL_PREVIEW";
    }
    function staticGet_instance() {
        if (::TransformInfosData.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfosData);
            if (!("TransformInfosData.instance" in ::jstatic)) {
                ::jstatic["TransformInfosData.instance"] <- null;
                ::jstatic["TransformInfosData.instance"] <- ::TransformInfosData().jinit_TransformInfosData_0();
            }
        }
        return ::jstatic["TransformInfosData.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfosData.jclinitstate[0] != 3) ::jclinit(::TransformInfosData);
        ::jstatic["TransformInfosData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfosData, ["instance"]);
    }
    

    function jinit_TransformInfosData_0() {
        if (::TransformInfosData.jclinitstate[0] != 3) ::jclinit(::TransformInfosData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfosData();
        return this;
    }
    

    function getInstance_0() {
        return ::TransformInfosData.staticGet_instance();
    }
}


