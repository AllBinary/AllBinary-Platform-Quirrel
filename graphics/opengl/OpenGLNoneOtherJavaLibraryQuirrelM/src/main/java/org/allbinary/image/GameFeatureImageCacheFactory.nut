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

::GameFeatureImageCacheFactory <- class(::JObject) {
    static jclassname = "GameFeatureImageCacheFactory";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";

    function initFields_GameFeatureImageCacheFactory() {
    }

    function jinit_GameFeatureImageCacheFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameFeatureImageCacheFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::ImageCacheFactory.getInstance_0();
    }
    

    function init_0() {
        ::ImageCacheFactory.init_0();
    }
    

    function releaseAll_0() {
        ::ImageCacheFactory.getInstance_0().releaseAll_0();
    }
}


