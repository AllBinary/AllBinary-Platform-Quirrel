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
// package org.allbinary.debug

::NoDebug <- class(::JObject) {
    static jclassname = "NoDebug";
    static jpackage = "org.allbinary.debug";
    static jinterfaces = " DebugInterface ";
    static jclinitstate = [0, "NoDebug"];

    function initFields_NoDebug() {
    }

    function jinit_NoDebug_0() {
        if (::NoDebug.jclinitstate[0] != 3) ::jclinit(::NoDebug);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoDebug();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::NoDebug.jclinitstate[0] != 3) {
            ::jclinit(::NoDebug);
            if (!("NoDebug.SINGLETON" in ::jstatic)) {
                ::jstatic["NoDebug.SINGLETON"] <- null;
                ::jstatic["NoDebug.SINGLETON"] <- ::NoDebug().jinit_NoDebug_0();
            }
        }
        return ::jstatic["NoDebug.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NoDebug.jclinitstate[0] != 3) ::jclinit(::NoDebug);
        ::jstatic["NoDebug.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoDebug, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NoDebug.staticGet_SINGLETON();
    }
    

    function start_0() {
    }
    

    function stop_0() {
    }
    

    function getMaxTime_0() {
        return 10000;
    }
    

    function getStartTime_0() {
        return 0;
    }
    

    function isRunning_0() {
        return false;
    }
}


