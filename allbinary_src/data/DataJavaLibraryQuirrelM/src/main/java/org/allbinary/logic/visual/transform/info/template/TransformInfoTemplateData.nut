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
// package org.allbinary.logic.visual.transform.info.template

::TransformInfoTemplateData <- class(::JObject) {
    static jclassname = "TransformInfoTemplateData";
    static jpackage = "org.allbinary.logic.visual.transform.info.template";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfoTemplateData"];
    UNCRYPTED_EXTENSION = null;
    ENCRYPTED_EXTENSION = null;

    function initFields_TransformInfoTemplateData() {
        this.UNCRYPTED_EXTENSION = "xsl";
        this.ENCRYPTED_EXTENSION = "abv";
    }
    function staticGet_instance() {
        if (::TransformInfoTemplateData.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoTemplateData);
            if (!("TransformInfoTemplateData.instance" in ::jstatic)) {
                ::jstatic["TransformInfoTemplateData.instance"] <- null;
                ::jstatic["TransformInfoTemplateData.instance"] <- ::TransformInfoTemplateData().jinit_TransformInfoTemplateData_0();
            }
        }
        return ::jstatic["TransformInfoTemplateData.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoTemplateData.jclinitstate[0] != 3) ::jclinit(::TransformInfoTemplateData);
        ::jstatic["TransformInfoTemplateData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoTemplateData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoTemplateData.staticGet_instance();
    }
    

    function jinit_TransformInfoTemplateData_0() {
        if (::TransformInfoTemplateData.jclinitstate[0] != 3) ::jclinit(::TransformInfoTemplateData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoTemplateData();
        return this;
    }
}


