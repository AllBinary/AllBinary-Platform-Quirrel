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

//OpenGLESNullImageJavaLibrary
::OpenGLImageCacheFactory <- class(::JObject) {
    static jclassname = "OpenGLImageCacheFactory";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLImageCacheFactory"];

    function initFields_OpenGLImageCacheFactory() {
    }

    function jinit_OpenGLImageCacheFactory_0() {
        if (::OpenGLImageCacheFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLImageCacheFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLImageCacheFactory();
        return this;
    }
    function staticGet_IMAGE_CACHE() {
        if (::OpenGLImageCacheFactory.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLImageCacheFactory);
            if (!("OpenGLImageCacheFactory.IMAGE_CACHE" in ::jstatic)) {
                ::jstatic["OpenGLImageCacheFactory.IMAGE_CACHE"] <- null;
                ::jstatic["OpenGLImageCacheFactory.IMAGE_CACHE"] <- ::ImageCache.staticGet_NULL_IMAGE_CACHE();
            }
        }
        return ::jstatic["OpenGLImageCacheFactory.IMAGE_CACHE"];
    }
    function staticSet_IMAGE_CACHE(value) {
        if (::OpenGLImageCacheFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLImageCacheFactory);
        ::jstatic["OpenGLImageCacheFactory.IMAGE_CACHE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLImageCacheFactory, ["IMAGE_CACHE"]);
    }
    

    function getInstance_0() {
        return ::OpenGLImageCacheFactory.staticGet_IMAGE_CACHE();
    }
    

    function init_0() {
        if (::OpenGLImageCacheFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLImageCacheFactory);
        if ((::OpenGLImageCacheFactory.staticGet_IMAGE_CACHE() == null)) {
        }
    }
}


