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

::OpenGLImageFactory <- class(::JObject) {
    static jclassname = "OpenGLImageFactory";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLImageFactory"];

    function initFields_OpenGLImageFactory() {
    }

    function jinit_OpenGLImageFactory_0() {
        if (::OpenGLImageFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLImageFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLImageFactory();
        return this;
    }
    function staticGet_NULL_OPENGL_IMAGE_FACTORY() {
        if (::OpenGLImageFactory.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLImageFactory);
            if (!("OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY" in ::jstatic)) {
                ::jstatic["OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY"] <- null;
                ::jstatic["OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY"] <- ::OpenGLImageFactory().jinit_OpenGLImageFactory_0();
            }
        }
        return ::jstatic["OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY"];
    }
    function staticSet_NULL_OPENGL_IMAGE_FACTORY(value) {
        if (::OpenGLImageFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLImageFactory);
        ::jstatic["OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLImageFactory, ["NULL_OPENGL_IMAGE_FACTORY"]);
    }
    

    function getInstance_3(image, bitmapFactory, textureFactory) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


