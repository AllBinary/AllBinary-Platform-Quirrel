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
// package org.allbinary.android.input

::VirtualKeyboard <- class(::JObject) {
    static jclassname = "VirtualKeyboard";
    static jpackage = "org.allbinary.android.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "VirtualKeyboard"];

    function initFields_VirtualKeyboard() {
    }

    function jinit_VirtualKeyboard_0() {
        if (::VirtualKeyboard.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboard);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VirtualKeyboard();
        return this;
    }
    function staticGet_NULL_VIRTUAL_KEYBOARD() {
        if (::VirtualKeyboard.jclinitstate[0] != 3) {
            ::jclinit(::VirtualKeyboard);
            if (!("VirtualKeyboard.NULL_VIRTUAL_KEYBOARD" in ::jstatic)) {
                ::jstatic["VirtualKeyboard.NULL_VIRTUAL_KEYBOARD"] <- null;
                ::jstatic["VirtualKeyboard.NULL_VIRTUAL_KEYBOARD"] <- ::VirtualKeyboard().jinit_VirtualKeyboard_0();
            }
        }
        return ::jstatic["VirtualKeyboard.NULL_VIRTUAL_KEYBOARD"];
    }
    function staticSet_NULL_VIRTUAL_KEYBOARD(value) {
        if (::VirtualKeyboard.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboard);
        ::jstatic["VirtualKeyboard.NULL_VIRTUAL_KEYBOARD"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VirtualKeyboard, ["NULL_VIRTUAL_KEYBOARD"]);
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onVirtualKeyboardEvent_1(virtualKeyboardEvent) {
    }
    

    function forceHide_0() {
    }
    

    function hide_0() {
    }
}


