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
// package org.allbinary.game.ag.layer.hud.basic.notification

::GameNotification <- class(::JObject) {
    static jclassname = "GameNotification";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic.notification";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameNotification"];
    stringList = null;
    timeList = null;
    colorList = null;

    function initFields_GameNotification() {
        this.stringList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.timeList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.colorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_GameNotification_0() {
        if (::GameNotification.jclinitstate[0] != 3) ::jclinit(::GameNotification);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameNotification();
        return this;
    }
    function staticGet_NULL_GAME_NOTIFICATION_EVENT() {
        if (::GameNotification.jclinitstate[0] != 3) {
            ::jclinit(::GameNotification);
            if (!("GameNotification.NULL_GAME_NOTIFICATION_EVENT" in ::jstatic)) {
                ::jstatic["GameNotification.NULL_GAME_NOTIFICATION_EVENT"] <- null;
                ::jstatic["GameNotification.NULL_GAME_NOTIFICATION_EVENT"] <- ::GameNotificationEvent().jinit_GameNotificationEvent_5(::NullUtil.getInstance_0().NULL_OBJECT, ::StringUtil.getInstance_0().EMPTY_STRING, 0, ::BasicColorFactory.getInstance_0().RED, ::BooleanFactory.getInstance_0().FALSE);
            }
        }
        return ::jstatic["GameNotification.NULL_GAME_NOTIFICATION_EVENT"];
    }
    function staticSet_NULL_GAME_NOTIFICATION_EVENT(value) {
        if (::GameNotification.jclinitstate[0] != 3) ::jclinit(::GameNotification);
        ::jstatic["GameNotification.NULL_GAME_NOTIFICATION_EVENT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameNotification, ["NULL_GAME_NOTIFICATION_EVENT"]);
    }
    

    function add_3(string, seconds, basicColor) {
        if (!::jcall(this.stringList, "contains_1", string)) {
            this.stringList.add_1(string);
            this.timeList.add_1(seconds);
            this.colorList.add_1(basicColor);
        }
    }
    

    function clear_0() {
        this.stringList.clear_0();
        this.timeList.clear_0();
        this.colorList.clear_0();
    }
    

    function getSize_0() {
        return this.stringList.size_0();
    }
}


