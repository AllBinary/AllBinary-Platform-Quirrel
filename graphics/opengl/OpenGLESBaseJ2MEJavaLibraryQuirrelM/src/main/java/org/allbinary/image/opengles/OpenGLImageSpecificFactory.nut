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
// package org.allbinary.image.opengles

::OpenGLImageSpecificFactory <- class(::JObject) {
    static jclassname = "OpenGLImageSpecificFactory";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLImageSpecificFactory"];
    imageFactory = null;
    updating = false;

    function initFields_OpenGLImageSpecificFactory() {
        this.imageFactory = ::OpenGLImageFactory.staticGet_NULL_OPENGL_IMAGE_FACTORY();
        this.updating = false;
    }

    function jinit_OpenGLImageSpecificFactory_0() {
        if (::OpenGLImageSpecificFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLImageSpecificFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLImageSpecificFactory();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLImageSpecificFactory.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLImageSpecificFactory);
            if (!("OpenGLImageSpecificFactory.instance" in ::jstatic)) {
                ::jstatic["OpenGLImageSpecificFactory.instance"] <- null;
                ::jstatic["OpenGLImageSpecificFactory.instance"] <- ::OpenGLImageSpecificFactory().jinit_OpenGLImageSpecificFactory_0();
            }
        }
        return ::jstatic["OpenGLImageSpecificFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLImageSpecificFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLImageSpecificFactory);
        ::jstatic["OpenGLImageSpecificFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLImageSpecificFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLImageSpecificFactory.staticGet_instance();
    }
    

    function setImageFactory_1(imageFactory) {
        this.imageFactory = imageFactory;
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Selected Image Factory: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.imageFactory)), "toString_0"), this, "setImageFactory");
    }
    

    function getImageFactory_0() {
        return this.imageFactory;
    }
}


