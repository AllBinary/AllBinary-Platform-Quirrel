/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.device

::OpenGLESGraphicsCompositeFactory <- class(::JObject) {
    static jclassname = "OpenGLESGraphicsCompositeFactory";
    static jpackage = "org.allbinary.device";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLESGraphicsCompositeFactory"];
    openGLESGraphicsFactory = null;

    function initFields_OpenGLESGraphicsCompositeFactory() {
        this.openGLESGraphicsFactory = ::OpenGLESGraphicsFactory().jinit_OpenGLESGraphicsFactory_0();
    }

    function jinit_OpenGLESGraphicsCompositeFactory_0() {
        if (::OpenGLESGraphicsCompositeFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLESGraphicsCompositeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESGraphicsCompositeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLESGraphicsCompositeFactory.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLESGraphicsCompositeFactory);
            if (!("OpenGLESGraphicsCompositeFactory.instance" in ::jstatic)) {
                ::jstatic["OpenGLESGraphicsCompositeFactory.instance"] <- null;
                ::jstatic["OpenGLESGraphicsCompositeFactory.instance"] <- ::OpenGLESGraphicsCompositeFactory().jinit_OpenGLESGraphicsCompositeFactory_0();
            }
        }
        return ::jstatic["OpenGLESGraphicsCompositeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLESGraphicsCompositeFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLESGraphicsCompositeFactory);
        ::jstatic["OpenGLESGraphicsCompositeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLESGraphicsCompositeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLESGraphicsCompositeFactory.staticGet_instance();
    }
    

    function set_1(openGLESGraphicsFactory) {
        this.openGLESGraphicsFactory = openGLESGraphicsFactory;
    }
    

    function get_0() {
        return this.openGLESGraphicsFactory;
    }
}


