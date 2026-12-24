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
// package org.allbinary.android.input.api3

::VirtualKeyboardAPI3 <- class(::VirtualKeyboard) {
    static jclassname = "VirtualKeyboardAPI3";
    static jpackage = "org.allbinary.android.input.api3";
    static jinterfaces = " VirtualKeyboardEventListenerInterface ";
    static jclinitstate = [0, "VirtualKeyboardAPI3"];
    virtualKeyboard = false;
    activity = null;
    showVirtualKeyboardRunnable = null;
    hideVirtualKeyboardRunnable = null;

    function initFields_VirtualKeyboardAPI3() {
        ;
        ;
        ;
        ;
    }
    function staticGet_MAX_API() {
        if (::VirtualKeyboardAPI3.jclinitstate[0] != 3) {
            ::jclinit(::VirtualKeyboardAPI3);
            if (!("VirtualKeyboardAPI3.MAX_API" in ::jstatic)) {
                ::jstatic["VirtualKeyboardAPI3.MAX_API"] <- 0;
                ::jstatic["VirtualKeyboardAPI3.MAX_API"] <- ::Integer.staticGet_MAX_VALUE();
            }
        }
        return ::jstatic["VirtualKeyboardAPI3.MAX_API"];
    }
    function staticSet_MAX_API(value) {
        if (::VirtualKeyboardAPI3.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboardAPI3);
        ::jstatic["VirtualKeyboardAPI3.MAX_API"] <- value;
        return value;
    };
    function staticGet_MIN_API() {
        if (::VirtualKeyboardAPI3.jclinitstate[0] != 3) {
            ::jclinit(::VirtualKeyboardAPI3);
            if (!("VirtualKeyboardAPI3.MIN_API" in ::jstatic)) {
                ::jstatic["VirtualKeyboardAPI3.MIN_API"] <- 0;
                ::jstatic["VirtualKeyboardAPI3.MIN_API"] <- 3;
            }
        }
        return ::jstatic["VirtualKeyboardAPI3.MIN_API"];
    }
    function staticSet_MIN_API(value) {
        if (::VirtualKeyboardAPI3.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboardAPI3);
        ::jstatic["VirtualKeyboardAPI3.MIN_API"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VirtualKeyboardAPI3, ["MAX_API", "MIN_API"]);
    }
    

    function jinit_VirtualKeyboardAPI3_1(activity) {
        if (::VirtualKeyboardAPI3.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboardAPI3);
        ::VirtualKeyboard.jinit_VirtualKeyboard_0.call(this);
        this.initFields_VirtualKeyboardAPI3();
        this.activity = activity;
        this.showVirtualKeyboardRunnable = ::ShowVirtualKeyboardRunnable().jinit_ShowVirtualKeyboardRunnable_1(this.activity);
        this.hideVirtualKeyboardRunnable = ::HideVirtualKeyboardRunnable().jinit_HideVirtualKeyboardRunnable_1(this.activity);
        local virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
        virtualKeyboardEventHandler.removeAllListeners_0();
        virtualKeyboardEventHandler.addListenerInterface_1(this);
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onVirtualKeyboardEvent_1(virtualKeyboardEvent) {
        local isShow = virtualKeyboardEvent.getSource_0();
        if (::jcall(isShow, "booleanValue_0")) {
            this.showVirtualKeyboard_0();
        } else {
            this.hideVirtualKeyboard_0();
        }
    }
    

    function forceHide_0() {
        this.hideVirtualKeyboard_0();
    }
    

    function hide_0() {
        if (this.virtualKeyboard) {
            this.forceHide_0();
        }
    }
    

    function showVirtualKeyboard_0() {
        this.activity.runOnUiThread_1(this.showVirtualKeyboardRunnable);
        this.virtualKeyboard = true;
    }
    

    function hideVirtualKeyboard_0() {
        this.activity.runOnUiThread_1(this.hideVirtualKeyboardRunnable);
        this.virtualKeyboard = false;
    }
}


