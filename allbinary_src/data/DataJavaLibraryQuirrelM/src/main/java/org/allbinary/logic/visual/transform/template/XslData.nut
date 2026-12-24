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
// package org.allbinary.logic.visual.transform.template

::XslData <- class(::JObject) {
    static jclassname = "XslData";
    static jpackage = "org.allbinary.logic.visual.transform.template";
    static jinterfaces = " ";
    static jclinitstate = [0, "XslData"];
    NAME = null;
    ROOT_IMPORT_URI = null;

    function initFields_XslData() {
        this.NAME = "XSL_NAME";
        this.ROOT_IMPORT_URI = "ROOT_IMPORT_URI";
    }
    function staticGet_instance() {
        if (::XslData.jclinitstate[0] != 3) {
            ::jclinit(::XslData);
            if (!("XslData.instance" in ::jstatic)) {
                ::jstatic["XslData.instance"] <- null;
                ::jstatic["XslData.instance"] <- ::XslData().jinit_XslData_0();
            }
        }
        return ::jstatic["XslData.instance"];
    }
    function staticSet_instance(value) {
        if (::XslData.jclinitstate[0] != 3) ::jclinit(::XslData);
        ::jstatic["XslData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::XslData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::XslData.staticGet_instance();
    }
    

    function jinit_XslData_0() {
        if (::XslData.jclinitstate[0] != 3) ::jclinit(::XslData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XslData();
        return this;
    }
}


