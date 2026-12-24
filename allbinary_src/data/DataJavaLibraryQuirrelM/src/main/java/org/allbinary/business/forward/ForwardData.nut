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
// package org.allbinary.business.forward

::ForwardData <- class(::JObject) {
    static jclassname = "ForwardData";
    static jpackage = "org.allbinary.business.forward";
    static jinterfaces = " ";
    static jclinitstate = [0, "ForwardData"];
    PAGE = null;
    NAME = null;
    VALUE = null;

    function initFields_ForwardData() {
        this.PAGE = "FORWARD_PAGE";
        this.NAME = "FORWARD_NAME";
        this.VALUE = "FORWARD_VALUE";
    }
    function staticGet_instance() {
        if (::ForwardData.jclinitstate[0] != 3) {
            ::jclinit(::ForwardData);
            if (!("ForwardData.instance" in ::jstatic)) {
                ::jstatic["ForwardData.instance"] <- null;
                ::jstatic["ForwardData.instance"] <- ::ForwardData().jinit_ForwardData_0();
            }
        }
        return ::jstatic["ForwardData.instance"];
    }
    function staticSet_instance(value) {
        if (::ForwardData.jclinitstate[0] != 3) ::jclinit(::ForwardData);
        ::jstatic["ForwardData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ForwardData, ["instance"]);
    }
    

    function jinit_ForwardData_0() {
        if (::ForwardData.jclinitstate[0] != 3) ::jclinit(::ForwardData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ForwardData();
        return this;
    }
    

    function getInstance_0() {
        return ::ForwardData.staticGet_instance();
    }
}


