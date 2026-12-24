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
// package org.allbinary.android.api19

::ActivityFractureUtilAPI19 <- class(::ActivityFractureUtilAPI5) {
    static jclassname = "ActivityFractureUtilAPI19";
    static jpackage = "org.allbinary.android.api19";
    static jinterfaces = " ";
    static jclinitstate = [0, "ActivityFractureUtilAPI19"];

    function initFields_ActivityFractureUtilAPI19() {
    }

    function jinit_ActivityFractureUtilAPI19_0() {
        if (::ActivityFractureUtilAPI19.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI19);
        ::ActivityFractureUtilAPI5.jinit_ActivityFractureUtilAPI5_0.call(this);
        this.initFields_ActivityFractureUtilAPI19();
        return this;
    }
    function staticGet_instance19() {
        if (::ActivityFractureUtilAPI19.jclinitstate[0] != 3) {
            ::jclinit(::ActivityFractureUtilAPI19);
            if (!("ActivityFractureUtilAPI19.instance19" in ::jstatic)) {
                ::jstatic["ActivityFractureUtilAPI19.instance19"] <- null;
                ::jstatic["ActivityFractureUtilAPI19.instance19"] <- ::ActivityFractureUtilAPI19().jinit_ActivityFractureUtilAPI19_0();
            }
        }
        return ::jstatic["ActivityFractureUtilAPI19.instance19"];
    }
    function staticSet_instance19(value) {
        if (::ActivityFractureUtilAPI19.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI19);
        ::jstatic["ActivityFractureUtilAPI19.instance19"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ActivityFractureUtilAPI19, ["instance19"]);
    }
    

    function getInstance_0() {
        return ::ActivityFractureUtilAPI19.staticGet_instance19();
    }
    

    function setFullScreen_1(activity) {
        local decorView = activity.getWindow_0().getDecorView_0();
        local visibility = ((::View.staticGet_SYSTEM_UI_FLAG_IMMERSIVE_STICKY() | ::View.staticGet_SYSTEM_UI_FLAG_HIDE_NAVIGATION()) | ::View.staticGet_SYSTEM_UI_FLAG_FULLSCREEN());
        decorView.setSystemUiVisibility_1(visibility);
    }
}


