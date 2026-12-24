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

::ScreenCaptureNoneFactory <- class(::JObject) {
    static jclassname = "ScreenCaptureNoneFactory";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScreenCaptureNoneFactory"];

    function initFields_ScreenCaptureNoneFactory() {
    }

    function jinit_ScreenCaptureNoneFactory_0() {
        if (::ScreenCaptureNoneFactory.jclinitstate[0] != 3) ::jclinit(::ScreenCaptureNoneFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScreenCaptureNoneFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ScreenCaptureNoneFactory.jclinitstate[0] != 3) {
            ::jclinit(::ScreenCaptureNoneFactory);
            if (!("ScreenCaptureNoneFactory.instance" in ::jstatic)) {
                ::jstatic["ScreenCaptureNoneFactory.instance"] <- null;
                ::jstatic["ScreenCaptureNoneFactory.instance"] <- ::ScreenCapture().jinit_ScreenCapture_0();
            }
        }
        return ::jstatic["ScreenCaptureNoneFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ScreenCaptureNoneFactory.jclinitstate[0] != 3) ::jclinit(::ScreenCaptureNoneFactory);
        ::jstatic["ScreenCaptureNoneFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScreenCaptureNoneFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ScreenCaptureNoneFactory.staticGet_instance();
    }
}


