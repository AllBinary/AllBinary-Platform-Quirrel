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
// package org.allbinary.android.api1

::ActivityFractureUtilAPI1 <- class(::ActivityFractureUtil) {
    static jclassname = "ActivityFractureUtilAPI1";
    static jpackage = "org.allbinary.android.api1";
    static jinterfaces = " ";
    static jclinitstate = [0, "ActivityFractureUtilAPI1"];

    function initFields_ActivityFractureUtilAPI1() {
    }

    function jinit_ActivityFractureUtilAPI1_0() {
        if (::ActivityFractureUtilAPI1.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI1);
        ::ActivityFractureUtil.jinit_ActivityFractureUtil_0.call(this);
        this.initFields_ActivityFractureUtilAPI1();
        return this;
    }
    function staticGet_instance() {
        if (::ActivityFractureUtilAPI1.jclinitstate[0] != 3) {
            ::jclinit(::ActivityFractureUtilAPI1);
            if (!("ActivityFractureUtilAPI1.instance" in ::jstatic)) {
                ::jstatic["ActivityFractureUtilAPI1.instance"] <- null;
                ::jstatic["ActivityFractureUtilAPI1.instance"] <- ::ActivityFractureUtilAPI1().jinit_ActivityFractureUtilAPI1_0();
            }
        }
        return ::jstatic["ActivityFractureUtilAPI1.instance"];
    }
    function staticSet_instance(value) {
        if (::ActivityFractureUtilAPI1.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI1);
        ::jstatic["ActivityFractureUtilAPI1.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ActivityFractureUtilAPI1, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ActivityFractureUtilAPI1.staticGet_instance();
    }
    

    function process_1(activity) {
    }
    

    function setFullScreen_1(activity) {
        activity.getWindow_0().setFlags_2(::WindowManager.staticGet_LayoutParams().FLAG_FULLSCREEN, ::WindowManager.staticGet_LayoutParams().FLAG_FULLSCREEN);
    }
}


