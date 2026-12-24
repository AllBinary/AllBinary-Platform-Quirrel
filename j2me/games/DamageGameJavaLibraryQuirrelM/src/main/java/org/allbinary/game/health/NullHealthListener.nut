/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.health

::NullHealthListener <- class(::JObject) {
    static jclassname = "NullHealthListener";
    static jpackage = "org.allbinary.game.health";
    static jinterfaces = " HealthListenerInterface ";
    static jclinitstate = [0, "NullHealthListener"];

    function initFields_NullHealthListener() {
    }

    function jinit_NullHealthListener_0() {
        if (::NullHealthListener.jclinitstate[0] != 3) ::jclinit(::NullHealthListener);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullHealthListener();
        return this;
    }
    function staticGet_NULL_HEALTH_LISTENER() {
        if (::NullHealthListener.jclinitstate[0] != 3) {
            ::jclinit(::NullHealthListener);
            if (!("NullHealthListener.NULL_HEALTH_LISTENER" in ::jstatic)) {
                ::jstatic["NullHealthListener.NULL_HEALTH_LISTENER"] <- null;
                ::jstatic["NullHealthListener.NULL_HEALTH_LISTENER"] <- ::NullHealthListener().jinit_NullHealthListener_0();
            }
        }
        return ::jstatic["NullHealthListener.NULL_HEALTH_LISTENER"];
    }
    function staticSet_NULL_HEALTH_LISTENER(value) {
        if (::NullHealthListener.jclinitstate[0] != 3) ::jclinit(::NullHealthListener);
        ::jstatic["NullHealthListener.NULL_HEALTH_LISTENER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullHealthListener, ["NULL_HEALTH_LISTENER"]);
    }
    

    function onHealthChange_0() {
    }
}


