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
// package org.allbinary.business.error

::ErrorData <- class(::JObject) {
    static jclassname = "ErrorData";
    static jpackage = "org.allbinary.business.error";
    static jinterfaces = " ";
    static jclinitstate = [0, "ErrorData"];
    NAME = null;
    TEXT = null;

    function initFields_ErrorData() {
        this.NAME = "ERROR_NAME";
        this.TEXT = "ERROR_TEXT";
    }
    function staticGet_instance() {
        if (::ErrorData.jclinitstate[0] != 3) {
            ::jclinit(::ErrorData);
            if (!("ErrorData.instance" in ::jstatic)) {
                ::jstatic["ErrorData.instance"] <- null;
                ::jstatic["ErrorData.instance"] <- ::ErrorData().jinit_ErrorData_0();
            }
        }
        return ::jstatic["ErrorData.instance"];
    }
    function staticSet_instance(value) {
        if (::ErrorData.jclinitstate[0] != 3) ::jclinit(::ErrorData);
        ::jstatic["ErrorData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ErrorData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ErrorData.staticGet_instance();
    }
    

    function jinit_ErrorData_0() {
        if (::ErrorData.jclinitstate[0] != 3) ::jclinit(::ErrorData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ErrorData();
        return this;
    }
}


