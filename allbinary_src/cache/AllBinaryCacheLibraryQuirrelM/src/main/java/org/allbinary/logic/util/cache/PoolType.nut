/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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

::PoolType <- class(::JObject) {
    static jclassname = "PoolType";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " ";
    cacheType = null;

    function initFields_PoolType() {
        ;
    }
    

    function jinit_PoolType_1(cacheType) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PoolType();
        this.cacheType = cacheType;
        return this;
    }
    

    function getCacheType_0() {
        return this.cacheType;
    }
    

    function toString_0() {
        local POOL_TYPE = "PoolType: ";
        return (POOL_TYPE + ::jcall(this.getCacheType_0(), "toString_0"));
    }
}


