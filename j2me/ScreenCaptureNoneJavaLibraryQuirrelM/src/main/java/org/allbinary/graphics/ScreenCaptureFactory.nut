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
// package org.allbinary.graphics

::ScreenCaptureFactory <- class(::JObject) {
    static jclassname = "ScreenCaptureFactory";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScreenCaptureFactory"];

    function initFields_ScreenCaptureFactory() {
    }

    function jinit_ScreenCaptureFactory_0() {
        if (::ScreenCaptureFactory.jclinitstate[0] != 3) ::jclinit(::ScreenCaptureFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScreenCaptureFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ScreenCaptureFactory.jclinitstate[0] != 3) {
            ::jclinit(::ScreenCaptureFactory);
            if (!("ScreenCaptureFactory.instance" in ::jstatic)) {
                ::jstatic["ScreenCaptureFactory.instance"] <- null;
                ::jstatic["ScreenCaptureFactory.instance"] <- ::ScreenCaptureNoneFactory.getInstance_0();
            }
        }
        return ::jstatic["ScreenCaptureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ScreenCaptureFactory.jclinitstate[0] != 3) ::jclinit(::ScreenCaptureFactory);
        ::jstatic["ScreenCaptureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScreenCaptureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ScreenCaptureFactory.staticGet_instance();
    }
}


