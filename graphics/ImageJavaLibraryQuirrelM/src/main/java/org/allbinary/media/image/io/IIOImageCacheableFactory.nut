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
// package org.allbinary.media.image.io

::IIOImageCacheableFactory <- class(::JObject) {
    static jclassname = "IIOImageCacheableFactory";
    static jpackage = "org.allbinary.media.image.io";
    static jinterfaces = " CacheableInterfaceFactoryInterface ";

    function initFields_IIOImageCacheableFactory() {
    }
    

    function jinit_IIOImageCacheableFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_IIOImageCacheableFactory();
        return this;
    }
    

    function getInstance_1(key) {
        return ::IIOImageCacheable().jinit_IIOImageCacheable_1(key);
    }
}


