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
// package org.allbinary.android.api5

::ActivityFractureUtilAPI5 <- class(::ActivityFractureUtilAPI1) {
    static jclassname = "ActivityFractureUtilAPI5";
    static jpackage = "org.allbinary.android.api5";
    static jinterfaces = " ";
    static jclinitstate = [0, "ActivityFractureUtilAPI5"];
    FEATURE_TOUCHSCREEN_MULTITOUCH = null;
    FEATURE_TOUCHSCREEN = null;
    FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = null;

    function initFields_ActivityFractureUtilAPI5() {
        this.FEATURE_TOUCHSCREEN_MULTITOUCH = "android.hardware.touchscreen.multitouch";
        this.FEATURE_TOUCHSCREEN = "android.hardware.touchscreen";
        this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = "android.hardware.touchscreen.multitouch.distinct";
    }

    function jinit_ActivityFractureUtilAPI5_0() {
        if (::ActivityFractureUtilAPI5.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI5);
        ::ActivityFractureUtilAPI1.jinit_ActivityFractureUtilAPI1_0.call(this);
        this.initFields_ActivityFractureUtilAPI5();
        return this;
    }
    function staticGet_instance5() {
        if (::ActivityFractureUtilAPI5.jclinitstate[0] != 3) {
            ::jclinit(::ActivityFractureUtilAPI5);
            if (!("ActivityFractureUtilAPI5.instance5" in ::jstatic)) {
                ::jstatic["ActivityFractureUtilAPI5.instance5"] <- null;
                ::jstatic["ActivityFractureUtilAPI5.instance5"] <- ::ActivityFractureUtilAPI5().jinit_ActivityFractureUtilAPI5_0();
            }
        }
        return ::jstatic["ActivityFractureUtilAPI5.instance5"];
    }
    function staticSet_instance5(value) {
        if (::ActivityFractureUtilAPI5.jclinitstate[0] != 3) ::jclinit(::ActivityFractureUtilAPI5);
        ::jstatic["ActivityFractureUtilAPI5.instance5"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ActivityFractureUtilAPI5, ["instance5"]);
    }
    

    function getInstance_0() {
        return ::ActivityFractureUtilAPI5.staticGet_instance5();
    }
    

    function process_1(activity) {
        local touchScreenFactory = ::TouchScreenFactory.getInstance_0();
        local touchScreenTypeFactory = ::TouchScreenTypeFactory.getInstance_0();
        touchScreenFactory.setTouch_1(this.isTouch_1(activity));
        touchScreenFactory.setMultiTouch_1(this.isMultiTouch_1(activity));
        touchScreenFactory.setMultiTouchDistinct_1(this.isMultiTouchDistinct_1(activity));
        touchScreenTypeFactory.update_1(activity);
        local commonStrings = ::CommonStrings.getInstance_0();
        ::PreLogUtil.put_3(::jcall(touchScreenFactory, "toString_0"), this, commonStrings.PROCESS);
    }
    

    function isTouch_1(activity) {
        return this.isFeature_2(activity, this.FEATURE_TOUCHSCREEN);
    }
    

    function isMultiTouch_1(activity) {
        return this.isFeature_2(activity, this.FEATURE_TOUCHSCREEN_MULTITOUCH);
    }
    

    function isMultiTouchDistinct_1(activity) {
        return this.isFeature_2(activity, this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT);
    }
    

    function isFeature_2(activity, property) {
        return activity.getPackageManager_0().hasSystemFeature_1(property);
    }
}


