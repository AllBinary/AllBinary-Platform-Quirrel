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

::TransformInfoData <- class(::JObject) {
    static jclassname = "TransformInfoData";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfoData"];
    PARENT = null;
    MAPPED = null;
    NAME = null;
    DESCRIPTION = null;
    CATEGORY = null;
    OBJECTFILENAME = null;
    OBJECT = null;
    OBJECTCONFIGFILENAME = null;
    OBJECTCONFIG = null;
    TEMPLATEFILENAME = null;
    TEMPLATE = null;
    DATAFILENAME = null;
    DATA = null;
    LABEL = null;
    OWNER = null;
    PARTIAL = null;

    function initFields_TransformInfoData() {
        this.PARENT = "TRANSFORM_INFO_PARENT";
        this.MAPPED = "TRANSFORM_INFO_MAPPED";
        this.NAME = "TRANSFORM_INFO_NAME";
        this.DESCRIPTION = "TRANSFORM_INFO_DESCRIPTION";
        this.CATEGORY = "TRANSFORM_INFO_CATEGORY";
        this.OBJECTFILENAME = "TRANSFORM_INFO_OBJECTFILENAME";
        this.OBJECT = "TRANSFORM_INFO_OBJECT";
        this.OBJECTCONFIGFILENAME = "TRANSFORM_INFO_OBJECTCONFIGFILENAME";
        this.OBJECTCONFIG = "TRANSFORM_INFO_OBJECTCONFIG";
        this.TEMPLATEFILENAME = "TRANSFORM_INFO_TEMPLATEFILENAME";
        this.TEMPLATE = "TRANSFORM_INFO_TEMPLATE";
        this.DATAFILENAME = "TRANSFORM_INFO_DATAFILENAME";
        this.DATA = "TRANSFORM_INFO_DATA";
        this.LABEL = "TRANSFORM_INFO_LABEL";
        this.OWNER = ("OWNER_" + this.NAME);
        this.PARTIAL = ("PARTIAL_" + this.NAME);
    }
    function staticGet_instance() {
        if (::TransformInfoData.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoData);
            if (!("TransformInfoData.instance" in ::jstatic)) {
                ::jstatic["TransformInfoData.instance"] <- null;
                ::jstatic["TransformInfoData.instance"] <- ::TransformInfoData().jinit_TransformInfoData_0();
            }
        }
        return ::jstatic["TransformInfoData.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoData.jclinitstate[0] != 3) ::jclinit(::TransformInfoData);
        ::jstatic["TransformInfoData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoData.staticGet_instance();
    }
    

    function jinit_TransformInfoData_0() {
        if (::TransformInfoData.jclinitstate[0] != 3) ::jclinit(::TransformInfoData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoData();
        return this;
    }
}


