/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion.api5

::GameInputMotionInfoAPI5 <- class(::GameInputMotionInfo) {
    static jclassname = "GameInputMotionInfoAPI5";
    static jpackage = "org.allbinary.android.input.motion.api5";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInputMotionInfoAPI5"];

    function initFields_GameInputMotionInfoAPI5() {
    }
    function staticGet_instance() {
        if (::GameInputMotionInfoAPI5.jclinitstate[0] != 3) {
            ::jclinit(::GameInputMotionInfoAPI5);
            if (!("GameInputMotionInfoAPI5.instance" in ::jstatic)) {
                ::jstatic["GameInputMotionInfoAPI5.instance"] <- null;
                ::jstatic["GameInputMotionInfoAPI5.instance"] <- ::GameInputMotionInfoAPI5().jinit_GameInputMotionInfoAPI5_0();
            }
        }
        return ::jstatic["GameInputMotionInfoAPI5.instance"];
    }
    function staticSet_instance(value) {
        if (::GameInputMotionInfoAPI5.jclinitstate[0] != 3) ::jclinit(::GameInputMotionInfoAPI5);
        ::jstatic["GameInputMotionInfoAPI5.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInputMotionInfoAPI5, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameInputMotionInfoAPI5.staticGet_instance();
    }
    

    function jinit_GameInputMotionInfoAPI5_0() {
        if (::GameInputMotionInfoAPI5.jclinitstate[0] != 3) ::jclinit(::GameInputMotionInfoAPI5);
        ::GameInputMotionInfo.jinit_GameInputMotionInfo_2.call(this, ::Integer.staticGet_MAX_VALUE(), 10);
        this.initFields_GameInputMotionInfoAPI5();
        return this;
    }
}


