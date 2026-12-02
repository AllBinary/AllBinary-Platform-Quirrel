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
// package org.allbinary.graphics.color

::ColorCacheableFactory <- class(::JObject) {
    static jclassname = "ColorCacheableFactory";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " CacheableInterfaceFactoryInterface ";

    function initFields_ColorCacheableFactory() {
    }
    

    function jinit_ColorCacheableFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorCacheableFactory();
        return this;
    }
    

    function getInstance_1(key) {
        return ::ColorCacheable().jinit_ColorCacheable_1(key);
    }
}


