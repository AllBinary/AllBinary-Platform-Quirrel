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

::NotificationBuilder <- class(::JObject) {
    static jclassname = "NotificationBuilder";
    static jpackage = "org.allbinary.content";
    static jinterfaces = " ";

    function initFields_NotificationBuilder() {
    }

    function jinit_NotificationBuilder_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NotificationBuilder();
        return this;
    }
    function staticGet_NULL_NOTIFICATION_BUILDER() {
        if (!("NotificationBuilder.NULL_NOTIFICATION_BUILDER" in ::jstatic)) {
            ::jstatic["NotificationBuilder.NULL_NOTIFICATION_BUILDER"] <- null;
            ::jstatic["NotificationBuilder.NULL_NOTIFICATION_BUILDER"] <- ::NotificationBuilder().jinit_NotificationBuilder_0();
        }
        return ::jstatic["NotificationBuilder.NULL_NOTIFICATION_BUILDER"];
    }
    function staticSet_NULL_NOTIFICATION_BUILDER(value) {
        ::jstatic["NotificationBuilder.NULL_NOTIFICATION_BUILDER"] <- value;
        return value;
    };
    

    function build_5(context, command, message, integer, pendingIntent) {
        return ::NullParcelable.staticGet_NULL_PARCELABLE();
    }
}


