/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.graphics.canvas.transition.progress

::ProgressEndListener <- class(::JObject) {
    static jclassname = "ProgressEndListener";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    static jclinitstate = [0, "ProgressEndListener"];

    function initFields_ProgressEndListener() {
    }

    function jinit_ProgressEndListener_0() {
        if (::ProgressEndListener.jclinitstate[0] != 3) ::jclinit(::ProgressEndListener);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ProgressEndListener();
        return this;
    }
    function staticGet_instance() {
        if (::ProgressEndListener.jclinitstate[0] != 3) {
            ::jclinit(::ProgressEndListener);
            if (!("ProgressEndListener.instance" in ::jstatic)) {
                ::jstatic["ProgressEndListener.instance"] <- null;
                ::jstatic["ProgressEndListener.instance"] <- ::ProgressEndListener().jinit_ProgressEndListener_0();
            }
        }
        return ::jstatic["ProgressEndListener.instance"];
    }
    function staticSet_instance(value) {
        if (::ProgressEndListener.jclinitstate[0] != 3) ::jclinit(::ProgressEndListener);
        ::jstatic["ProgressEndListener.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ProgressEndListener, ["instance"]);
    }
    

    function onEndEvent_0() {
    }
}


