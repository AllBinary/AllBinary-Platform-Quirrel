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
// package org.allbinary.android.api30

::ActivityFractureUtilAPI30 <- class(::ActivityFractureUtilAPI5) {
    static jclassname = "ActivityFractureUtilAPI30";
    static jpackage = "org.allbinary.android.api30";
    static jinterfaces = " ";
    static jclinitstate = [0, "ActivityFractureUtilAPI30"];

    function initFields_ActivityFractureUtilAPI30() {
    }

    function jinit_ActivityFractureUtilAPI30_0() {
        if (::ActivityFractureUtilAPI30.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI30);
        ::ActivityFractureUtilAPI5.jinit_ActivityFractureUtilAPI5_0.call(this);
        this.initFields_ActivityFractureUtilAPI30();
        return this;
    }
    function staticGet_instance30() {
        if (::ActivityFractureUtilAPI30.jclinitstate[0] != 3) {
            ::jclinit(::ActivityFractureUtilAPI30);
            if (!("ActivityFractureUtilAPI30.instance30" in ::jstatic)) {
                ::jstatic["ActivityFractureUtilAPI30.instance30"] <- null;
                ::jstatic["ActivityFractureUtilAPI30.instance30"] <- ::ActivityFractureUtilAPI30().jinit_ActivityFractureUtilAPI30_0();
            }
        }
        return ::jstatic["ActivityFractureUtilAPI30.instance30"];
    }
    function staticSet_instance30(value) {
        if (::ActivityFractureUtilAPI30.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI30);
        ::jstatic["ActivityFractureUtilAPI30.instance30"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ActivityFractureUtilAPI30, ["instance30"]);
    }
    

    function getInstance_0() {
        return ::ActivityFractureUtilAPI30.staticGet_instance30();
    }
    

    function setFullScreen_1(activity) {
        local window = activity.getWindow_0();
        local windowInsetsController = ::WindowCompat.getInsetsController_2(window, window.getDecorView_0());
        windowInsetsController.hide_1(::WindowInsetsCompat.staticGet_Type().systemBars_0());
        windowInsetsController.setSystemBarsBehavior_1(::WindowInsetsControllerCompat.staticGet_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE());
    }
}


