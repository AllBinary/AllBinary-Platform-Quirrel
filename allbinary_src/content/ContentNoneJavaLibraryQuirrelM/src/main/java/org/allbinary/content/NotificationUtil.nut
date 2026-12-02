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

    function initFields_NotificationUtil() {
    }

    function jinit_NotificationUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NotificationUtil();
        return this;
    }
    function staticGet_SINGLETON() {
        if (!("NotificationUtil.SINGLETON" in ::jstatic)) {
            ::jstatic["NotificationUtil.SINGLETON"] <- null;
            ::jstatic["NotificationUtil.SINGLETON"] <- ::NotificationUtil().jinit_NotificationUtil_0();
        }
        return ::jstatic["NotificationUtil.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["NotificationUtil.SINGLETON"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NotificationUtil.staticGet_SINGLETON();
    }
    

    function notify_3(command, resource, message) {
    }
}


