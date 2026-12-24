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
// package org.allbinary.android.api16

::ActivityFractureUtilAPI16 <- class(::ActivityFractureUtilAPI5) {
    static jclassname = "ActivityFractureUtilAPI16";
    static jpackage = "org.allbinary.android.api16";
    static jinterfaces = " ";
    static jclinitstate = [0, "ActivityFractureUtilAPI16"];

    function initFields_ActivityFractureUtilAPI16() {
    }

    function jinit_ActivityFractureUtilAPI16_0() {
        if (::ActivityFractureUtilAPI16.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI16);
        ::ActivityFractureUtilAPI5.jinit_ActivityFractureUtilAPI5_0.call(this);
        this.initFields_ActivityFractureUtilAPI16();
        return this;
    }
    function staticGet_instance16() {
        if (::ActivityFractureUtilAPI16.jclinitstate[0] != 3) {
            ::jclinit(::ActivityFractureUtilAPI16);
            if (!("ActivityFractureUtilAPI16.instance16" in ::jstatic)) {
                ::jstatic["ActivityFractureUtilAPI16.instance16"] <- null;
                ::jstatic["ActivityFractureUtilAPI16.instance16"] <- ::ActivityFractureUtilAPI16().jinit_ActivityFractureUtilAPI16_0();
            }
        }
        return ::jstatic["ActivityFractureUtilAPI16.instance16"];
    }
    function staticSet_instance16(value) {
        if (::ActivityFractureUtilAPI16.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI16);
        ::jstatic["ActivityFractureUtilAPI16.instance16"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ActivityFractureUtilAPI16, ["instance16"]);
    }
    

    function getInstance_0() {
        return ::ActivityFractureUtilAPI16.staticGet_instance16();
    }
    

    function setFullScreen_1(activity) {
        local decorView = activity.getWindow_0().getDecorView_0();
        local visibility = (::View.staticGet_SYSTEM_UI_FLAG_HIDE_NAVIGATION() | ::View.staticGet_SYSTEM_UI_FLAG_FULLSCREEN());
        decorView.setSystemUiVisibility_1(visibility);
    }
}


