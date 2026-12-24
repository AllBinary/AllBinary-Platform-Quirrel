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
// package org.allbinary.android.input.motion.api1

::GameInputMotionInfoAPI1 <- class(::GameInputMotionInfo) {
    static jclassname = "GameInputMotionInfoAPI1";
    static jpackage = "org.allbinary.android.input.motion.api1";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInputMotionInfoAPI1"];

    function initFields_GameInputMotionInfoAPI1() {
    }
    function staticGet_instance() {
        if (::GameInputMotionInfoAPI1.jclinitstate[0] != 3) {
            ::jclinit(::GameInputMotionInfoAPI1);
            if (!("GameInputMotionInfoAPI1.instance" in ::jstatic)) {
                ::jstatic["GameInputMotionInfoAPI1.instance"] <- null;
                ::jstatic["GameInputMotionInfoAPI1.instance"] <- ::GameInputMotionInfoAPI1().jinit_GameInputMotionInfoAPI1_0();
            }
        }
        return ::jstatic["GameInputMotionInfoAPI1.instance"];
    }
    function staticSet_instance(value) {
        if (::GameInputMotionInfoAPI1.jclinitstate[0] != 3) ::jclinit(::GameInputMotionInfoAPI1);
        ::jstatic["GameInputMotionInfoAPI1.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInputMotionInfoAPI1, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameInputMotionInfoAPI1.staticGet_instance();
    }
    

    function jinit_GameInputMotionInfoAPI1_0() {
        if (::GameInputMotionInfoAPI1.jclinitstate[0] != 3) ::jclinit(::GameInputMotionInfoAPI1);
        ::GameInputMotionInfo.jinit_GameInputMotionInfo_2.call(this, 4, 1);
        this.initFields_GameInputMotionInfoAPI1();
        return this;
    }
}


