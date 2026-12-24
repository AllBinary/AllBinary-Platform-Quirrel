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
// package org.allbinary.logic.io

::InputOutputTypeData <- class(::JObject) {
    static jclassname = "InputOutputTypeData";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputOutputTypeData"];
    NAME = null;
    FILE = null;
    RESPONSE = null;
    DB = null;
    JSP = null;
    JSP_FRAGMENT = null;
    PHP = null;
    ASP = null;
    PL = null;
    DEFAULT = null;
    DEFAULT_FRAGMENT = null;

    function initFields_InputOutputTypeData() {
        this.NAME = "INPUT_OUTPUT_TYPE_NAME";
        this.FILE = "INPUT_OUTPUT_TYPE_FILE";
        this.RESPONSE = "INPUT_OUTPUT_TYPE_RESPONSE";
        this.DB = "INPUT_OUTPUT_TYPE_DB";
        this.JSP = "jsp";
        this.JSP_FRAGMENT = "jspf";
        this.PHP = "php";
        this.ASP = "asp";
        this.PL = "pl";
        this.DEFAULT = this.JSP;
        this.DEFAULT_FRAGMENT = this.JSP_FRAGMENT;
    }
    function staticGet_instance() {
        if (::InputOutputTypeData.jclinitstate[0] != 3) {
            ::jclinit(::InputOutputTypeData);
            if (!("InputOutputTypeData.instance" in ::jstatic)) {
                ::jstatic["InputOutputTypeData.instance"] <- null;
                ::jstatic["InputOutputTypeData.instance"] <- ::InputOutputTypeData().jinit_InputOutputTypeData_0();
            }
        }
        return ::jstatic["InputOutputTypeData.instance"];
    }
    function staticSet_instance(value) {
        if (::InputOutputTypeData.jclinitstate[0] != 3) ::jclinit(::InputOutputTypeData);
        ::jstatic["InputOutputTypeData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputOutputTypeData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InputOutputTypeData.staticGet_instance();
    }
    

    function jinit_InputOutputTypeData_0() {
        if (::InputOutputTypeData.jclinitstate[0] != 3) ::jclinit(::InputOutputTypeData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputOutputTypeData();
        return this;
    }
}


