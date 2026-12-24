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

::VirtualKeyboardFactory <- class(::JObject) {
    static jclassname = "VirtualKeyboardFactory";
    static jpackage = "org.allbinary.android.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "VirtualKeyboardFactory"];

    function initFields_VirtualKeyboardFactory() {
    }

    function jinit_VirtualKeyboardFactory_0() {
        if (::VirtualKeyboardFactory.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboardFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VirtualKeyboardFactory();
        return this;
    }
    function staticGet_virtualKeyboard() {
        if (::VirtualKeyboardFactory.jclinitstate[0] != 3) {
            ::jclinit(::VirtualKeyboardFactory);
            if (!("VirtualKeyboardFactory.virtualKeyboard" in ::jstatic)) {
                ::jstatic["VirtualKeyboardFactory.virtualKeyboard"] <- null;
                ::jstatic["VirtualKeyboardFactory.virtualKeyboard"] <- ::VirtualKeyboard.staticGet_NULL_VIRTUAL_KEYBOARD();
            }
        }
        return ::jstatic["VirtualKeyboardFactory.virtualKeyboard"];
    }
    function staticSet_virtualKeyboard(value) {
        if (::VirtualKeyboardFactory.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboardFactory);
        ::jstatic["VirtualKeyboardFactory.virtualKeyboard"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VirtualKeyboardFactory, ["virtualKeyboard"]);
    }
    

    function init_1(activity) {
        if (::VirtualKeyboardFactory.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboardFactory);
        local SDK_VERSION = ::AndroidInfoFactory.getInstance_0().getVersion_0();
        if ((SDK_VERSION <= 2)) {
            ::VirtualKeyboardFactory.staticSet_virtualKeyboard(::VirtualKeyboardAPI1().jinit_VirtualKeyboardAPI1_1(activity));
        } else {
            ::VirtualKeyboardFactory.staticSet_virtualKeyboard(::VirtualKeyboardAPI3().jinit_VirtualKeyboardAPI3_1(activity));
        }
    }
    

    function getInstance_0() {
        return ::VirtualKeyboardFactory.staticGet_virtualKeyboard();
    }
}


