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
// package org.allbinary.image

::ImageCacheFactory <- class(::JObject) {
    static jclassname = "ImageCacheFactory";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";

    function initFields_ImageCacheFactory() {
    }

    function jinit_ImageCacheFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageCacheFactory();
        return this;
    }
    function staticGet_IMAGE_CACHE() {
        if (!("ImageCacheFactory.IMAGE_CACHE" in ::jstatic)) {
            ::jstatic["ImageCacheFactory.IMAGE_CACHE"] <- null;
            ::jstatic["ImageCacheFactory.IMAGE_CACHE"] <- ::ImageCache().jinit_ImageCache_0();
        }
        return ::jstatic["ImageCacheFactory.IMAGE_CACHE"];
    }
    function staticSet_IMAGE_CACHE(value) {
        ::jstatic["ImageCacheFactory.IMAGE_CACHE"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ImageCacheFactory.staticGet_IMAGE_CACHE();
    }
    

    function init_0() {
    }
}


