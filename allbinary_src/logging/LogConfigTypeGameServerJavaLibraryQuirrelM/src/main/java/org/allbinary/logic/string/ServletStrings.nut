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
// package org.allbinary.logic.string

::ServletStrings <- class(::JObject) {
    static jclassname = "ServletStrings";
    static jpackage = "org.allbinary.logic.string";
    static jinterfaces = " ";
    static jclinitstate = [0, "ServletStrings"];
    DOPOST = null;
    DOGET = null;
    REQUEST_EXCEPTION = null;

    function initFields_ServletStrings() {
        this.DOPOST = "doPost";
        this.DOGET = "doGet";
        this.REQUEST_EXCEPTION = "Request Failed";
    }

    function jinit_ServletStrings_0() {
        if (::ServletStrings.jclinitstate[0] != 3) ::jclinit(::ServletStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ServletStrings();
        return this;
    }
    function staticGet_instance() {
        if (::ServletStrings.jclinitstate[0] != 3) {
            ::jclinit(::ServletStrings);
            if (!("ServletStrings.instance" in ::jstatic)) {
                ::jstatic["ServletStrings.instance"] <- null;
                ::jstatic["ServletStrings.instance"] <- ::ServletStrings().jinit_ServletStrings_0();
            }
        }
        return ::jstatic["ServletStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::ServletStrings.jclinitstate[0] != 3) ::jclinit(::ServletStrings);
        ::jstatic["ServletStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ServletStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ServletStrings.staticGet_instance();
    }
}


