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
// package org.allbinary.content

::NotificationUtil <- class(::JObject) {
    static jclassname = "NotificationUtil";
    static jpackage = "org.allbinary.content";
    static jinterfaces = " ";
    static jclinitstate = [0, "NotificationUtil"];
    logUtil = null;
    notificationManager = null;
    notificationBuilder = null;

    function initFields_NotificationUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.notificationManager = ::ResourceUtil.getInstance_0().getContext_0().getSystemService_1(::Context.staticGet_NOTIFICATION_SERVICE());
        ;
    }
    function staticGet_SINGLETON() {
        if (::NotificationUtil.jclinitstate[0] != 3) {
            ::jclinit(::NotificationUtil);
            if (!("NotificationUtil.SINGLETON" in ::jstatic)) {
                ::jstatic["NotificationUtil.SINGLETON"] <- null;
                ::jstatic["NotificationUtil.SINGLETON"] <- ::NotificationUtil().jinit_NotificationUtil_0();
            }
        }
        return ::jstatic["NotificationUtil.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NotificationUtil.jclinitstate[0] != 3) ::jclinit(::NotificationUtil);
        ::jstatic["NotificationUtil.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NotificationUtil, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NotificationUtil.staticGet_SINGLETON();
    }
    

    function jinit_NotificationUtil_0() {
        if (::NotificationUtil.jclinitstate[0] != 3) ::jclinit(::NotificationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NotificationUtil();
        local SDK_VERSION = ::AndroidInfoFactory.getInstance_0().getVersion_0();
        if ((SDK_VERSION > 22)) {
            this.notificationBuilder = ::NotificationBuilderAPI23().jinit_NotificationBuilderAPI23_0();
        } else {
            this.notificationBuilder = ::NotificationBuilder.staticGet_NULL_NOTIFICATION_BUILDER();
        }
        return this;
    }
    

    function notify_3(command, resource, message) {
        local context = ::ResourceUtil.getInstance_0().getContext_0();
        local intent = ::CommandUriAction.getInstance_0().getIntent_1(command);
        local integer = ::ResourceUtil.getInstance_0().getResourceId_1(resource);
        local FLAG_IMMUTABLE = ::jint(1 << (26 & 31));
        local SDK_VERSION = ::AndroidInfoFactory.getInstance_0().getVersion_0();
        local pendingIntent = ::PendingIntent.getActivity_4(context, 0, intent, ((SDK_VERSION > 22) ? FLAG_IMMUTABLE : 0));
        if ((this.notificationBuilder == null)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.EXCEPTION, this, commonStrings.NOT_IMPLEMENTED);
            return;
        }
        this.notificationBuilder.build_5(context, command, message, integer, pendingIntent);
    }
}


