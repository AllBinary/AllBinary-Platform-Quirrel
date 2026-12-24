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

::PrimaryPlayerQueueFactory <- class(::JObject) {
    static jclassname = "PrimaryPlayerQueueFactory";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "PrimaryPlayerQueueFactory"];

    function initFields_PrimaryPlayerQueueFactory() {
    }

    function jinit_PrimaryPlayerQueueFactory_0() {
        if (::PrimaryPlayerQueueFactory.jclinitstate[0] != 3) ::jclinit(::PrimaryPlayerQueueFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PrimaryPlayerQueueFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::PrimaryPlayerQueueFactory.jclinitstate[0] != 3) {
            ::jclinit(::PrimaryPlayerQueueFactory);
            if (!("PrimaryPlayerQueueFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["PrimaryPlayerQueueFactory.SINGLETON"] <- null;
                ::jstatic["PrimaryPlayerQueueFactory.SINGLETON"] <- ::PlayerQueue().jinit_PlayerQueue_1(4);
            }
        }
        return ::jstatic["PrimaryPlayerQueueFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::PrimaryPlayerQueueFactory.jclinitstate[0] != 3) ::jclinit(::PrimaryPlayerQueueFactory);
        ::jstatic["PrimaryPlayerQueueFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PrimaryPlayerQueueFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::PrimaryPlayerQueueFactory.staticGet_SINGLETON();
    }
}


