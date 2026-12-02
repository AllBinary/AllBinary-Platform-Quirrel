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
// package org.allbinary.android.input.api1

::VirtualKeyboardAPI1 <- class(::VirtualKeyboard) {
    static jclassname = "VirtualKeyboardAPI1";
    static jpackage = "org.allbinary.android.input.api1";
    static jinterfaces = " VirtualKeyboardEventListenerInterface ";

    function initFields_VirtualKeyboardAPI1() {
    }
    function staticGet_MIN_API() {
        if (!("VirtualKeyboardAPI1.MIN_API" in ::jstatic)) {
            ::jstatic["VirtualKeyboardAPI1.MIN_API"] <- 0;
            ::jstatic["VirtualKeyboardAPI1.MIN_API"] <- 1;
        }
        return ::jstatic["VirtualKeyboardAPI1.MIN_API"];
    }
    function staticSet_MIN_API(value) {
        ::jstatic["VirtualKeyboardAPI1.MIN_API"] <- value;
        return value;
    };
    function staticGet_MAX_API() {
        if (!("VirtualKeyboardAPI1.MAX_API" in ::jstatic)) {
            ::jstatic["VirtualKeyboardAPI1.MAX_API"] <- 0;
            ::jstatic["VirtualKeyboardAPI1.MAX_API"] <- 2;
        }
        return ::jstatic["VirtualKeyboardAPI1.MAX_API"];
    }
    function staticSet_MAX_API(value) {
        ::jstatic["VirtualKeyboardAPI1.MAX_API"] <- value;
        return value;
    };
    

    function jinit_VirtualKeyboardAPI1_1(activity) {
        ::VirtualKeyboard.jinit_VirtualKeyboard_0.call(this);
        this.initFields_VirtualKeyboardAPI1();
        return this;
    }
    

    function onVirtualKeyboardEvent_1(virtualKeyboardEvent) {
        ::VirtualKeyboard.onVirtualKeyboardEvent_1.call(this, virtualKeyboardEvent);
    }
    

    function onEvent_1(eventObject) {
        ::VirtualKeyboard.onEvent_1.call(this, eventObject);
    }
}


