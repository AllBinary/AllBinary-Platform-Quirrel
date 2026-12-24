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
// package org.allbinary.logic.communication.http

::AcceptableResponseFactory <- class(::JObject) {
    static jclassname = "AcceptableResponseFactory";
    static jpackage = "org.allbinary.logic.communication.http";
    static jinterfaces = " ";
    static jclinitstate = [0, "AcceptableResponseFactory"];
    HTML = null;
    WML = null;
    VXML = null;

    function initFields_AcceptableResponseFactory() {
        this.HTML = ::AcceptableResponse().jinit_AcceptableResponse_3("text/html", "html", 0);
        this.WML = ::AcceptableResponse().jinit_AcceptableResponse_3("text/wml", "wml", 1);
        this.VXML = ::AcceptableResponse().jinit_AcceptableResponse_3("text/vxml", "vxml", 2);
    }

    function jinit_AcceptableResponseFactory_0() {
        if (::AcceptableResponseFactory.jclinitstate[0] != 3) ::jclinit(::AcceptableResponseFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AcceptableResponseFactory();
        return this;
    }
    function staticGet_instance() {
        if (::AcceptableResponseFactory.jclinitstate[0] != 3) {
            ::jclinit(::AcceptableResponseFactory);
            if (!("AcceptableResponseFactory.instance" in ::jstatic)) {
                ::jstatic["AcceptableResponseFactory.instance"] <- null;
                ::jstatic["AcceptableResponseFactory.instance"] <- ::AcceptableResponseFactory().jinit_AcceptableResponseFactory_0();
            }
        }
        return ::jstatic["AcceptableResponseFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AcceptableResponseFactory.jclinitstate[0] != 3) ::jclinit(::AcceptableResponseFactory);
        ::jstatic["AcceptableResponseFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AcceptableResponseFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AcceptableResponseFactory.staticGet_instance();
    }
}


