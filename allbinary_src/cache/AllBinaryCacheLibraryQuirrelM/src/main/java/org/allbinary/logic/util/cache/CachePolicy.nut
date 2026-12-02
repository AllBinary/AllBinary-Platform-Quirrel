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

::CachePolicy <- class(::JObject) {
    static jclassname = "CachePolicy";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " ";
    name = null;
    maxTime = 0;
    maxSize = 0;

    function initFields_CachePolicy() {
        ;
        this.maxTime = 0;
        this.maxSize = 0;
    }
    

    function jinit_CachePolicy_3(name, maxTime, maxSize) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CachePolicy();
        this.name = name;
        this.setMaxTime_1(maxTime);
        this.setMaxSize_1(maxSize);
        return this;
    }
    

    function getMaxTime_0() {
        return this.maxTime;
    }
    

    function setMaxTime_1(maxTime) {
        this.maxTime = maxTime;
    }
    

    function getMaxSize_0() {
        return this.maxSize;
    }
    

    function setMaxSize_1(maxSize) {
        this.maxSize = maxSize;
    }
    

    function getName_0() {
        return this.name;
    }
}


