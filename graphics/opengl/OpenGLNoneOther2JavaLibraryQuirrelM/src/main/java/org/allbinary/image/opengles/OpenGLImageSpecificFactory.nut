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
    updating = false;

    function initFields_OpenGLImageSpecificFactory() {
        this.updating = false;
    }

    function jinit_OpenGLImageSpecificFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLImageSpecificFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("OpenGLImageSpecificFactory.instance" in ::jstatic)) {
            ::jstatic["OpenGLImageSpecificFactory.instance"] <- null;
            ::jstatic["OpenGLImageSpecificFactory.instance"] <- ::OpenGLImageSpecificFactory().jinit_OpenGLImageSpecificFactory_0();
        }
        return ::jstatic["OpenGLImageSpecificFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLImageSpecificFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OpenGLImageSpecificFactory.staticGet_instance();
    }
}


