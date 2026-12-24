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
// package org.allbinary.logic.system.security.licensing

::LockedFeatureNotificationUtil <- class(::JObject) {
    static jclassname = "LockedFeatureNotificationUtil";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "LockedFeatureNotificationUtil"];
    gameNotificationEvent = null;

    function initFields_LockedFeatureNotificationUtil() {
        this.gameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::LicenseStrings.getInstance_0().LOCKED, ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(3), ::BasicColorFactory.getInstance_0().RED, ::BooleanFactory.getInstance_0().FALSE);
    }

    function jinit_LockedFeatureNotificationUtil_0() {
        if (::LockedFeatureNotificationUtil.jclinitstate[0] != 3) ::jclinit(::LockedFeatureNotificationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LockedFeatureNotificationUtil();
        return this;
    }
    function staticGet_instance() {
        if (::LockedFeatureNotificationUtil.jclinitstate[0] != 3) {
            ::jclinit(::LockedFeatureNotificationUtil);
            if (!("LockedFeatureNotificationUtil.instance" in ::jstatic)) {
                ::jstatic["LockedFeatureNotificationUtil.instance"] <- null;
                ::jstatic["LockedFeatureNotificationUtil.instance"] <- ::LockedFeatureNotificationUtil().jinit_LockedFeatureNotificationUtil_0();
            }
        }
        return ::jstatic["LockedFeatureNotificationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::LockedFeatureNotificationUtil.jclinitstate[0] != 3) ::jclinit(::LockedFeatureNotificationUtil);
        ::jstatic["LockedFeatureNotificationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LockedFeatureNotificationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LockedFeatureNotificationUtil.staticGet_instance();
    }
    

    function fire_0() {
        ::PrimaryPlayerQueueFactory.getInstance_0().add_1(::ErrorSound.getInstance_0());
        ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.gameNotificationEvent);
    }
    

    function fireWithColor_1(basicColor) {
        ::PrimaryPlayerQueueFactory.getInstance_0().add_1(::ErrorSound.getInstance_0());
        this.gameNotificationEvent.setBasicColorP_1(basicColor);
        ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.gameNotificationEvent);
    }
}


