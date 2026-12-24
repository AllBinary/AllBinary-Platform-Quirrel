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
    notificationManager = null;

    function initFields_NotificationUtil() {
        this.notificationManager = ::ResourceUtil.getInstance_0().getContext_0().getSystemService_1(::Context.staticGet_NOTIFICATION_SERVICE());
    }

    function jinit_NotificationUtil_0() {
        if (::NotificationUtil.jclinitstate[0] != 3) ::jclinit(::NotificationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NotificationUtil();
        return this;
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
    

    function notify_3(command, resource, message) {
        local context = ::ResourceUtil.getInstance_0().getContext_0();
        local intent = ::CommandUriAction.getInstance_0().getIntent_1(command);
        local integer = ::ResourceUtil.getInstance_0().getResourceId_1(resource);
        local notification = ::Notification().jinit_Notification_3(::jcall(integer, "intValue_0"), message, ::System.currentTimeMillis_0());
        local pendingIntent = ::PendingIntent.getActivity_4(context, 0, intent, 0);
        notification.setLatestEventInfo_4(context, command.getLabel_0(), message, pendingIntent);
        this.notificationManager.notify_2(::jcall(::TsUtil.getInstance_0(), "hashCode_1", command), notification);
    }
}


