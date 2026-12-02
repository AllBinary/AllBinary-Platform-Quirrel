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
// package org.allbinary.logic.util.cache

::NoCacheableFactory <- class(::JObject) {
    static jclassname = "NoCacheableFactory";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " CacheableInterfaceFactoryInterface ";

    function initFields_NoCacheableFactory() {
    }
    

    function jinit_NoCacheableFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoCacheableFactory();
        return this;
    }
    

    function getInstance_1(key) {
        throw ::Exception().jinit_Exception_1("This Factory Does Not");
    }
}


