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
// package org.allbinary.media.audio

::SecondaryPlayerQueueFactory <- class(::JObject) {
    static jclassname = "SecondaryPlayerQueueFactory";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_SecondaryPlayerQueueFactory() {
    }

    function jinit_SecondaryPlayerQueueFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SecondaryPlayerQueueFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (!("SecondaryPlayerQueueFactory.SINGLETON" in ::jstatic)) {
            ::jstatic["SecondaryPlayerQueueFactory.SINGLETON"] <- null;
            ::jstatic["SecondaryPlayerQueueFactory.SINGLETON"] <- ::PlayerQueue().jinit_PlayerQueue_1(4);
        }
        return ::jstatic["SecondaryPlayerQueueFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["SecondaryPlayerQueueFactory.SINGLETON"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::SecondaryPlayerQueueFactory.staticGet_SINGLETON();
    }
}


