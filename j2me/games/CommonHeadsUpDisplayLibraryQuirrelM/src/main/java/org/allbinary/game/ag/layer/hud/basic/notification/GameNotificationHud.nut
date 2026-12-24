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

::GameNotificationHud <- class(::BasicHud) {
    static jclassname = "GameNotificationHud";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic.notification";
    static jinterfaces = " GameNotificationListenerInterface ";
    static jclinitstate = [0, "GameNotificationHud"];
    METHOD_NAME = null;
    lastGameNotificationEvent = null;

    function initFields_GameNotificationHud() {
        this.METHOD_NAME = "onGameNotificationEvent";
        this.lastGameNotificationEvent = ::GameNotification.staticGet_NULL_GAME_NOTIFICATION_EVENT();
    }
    function staticGet_NULL_GAME_NOTIFICATION() {
        if (::GameNotificationHud.jclinitstate[0] != 3) {
            ::jclinit(::GameNotificationHud);
            if (!("GameNotificationHud.NULL_GAME_NOTIFICATION" in ::jstatic)) {
                ::jstatic["GameNotificationHud.NULL_GAME_NOTIFICATION"] <- null;
                ::jstatic["GameNotificationHud.NULL_GAME_NOTIFICATION"] <- ::GameNotificationHud().jinit_GameNotificationHud_4(::BasicHudFactory.getInstance_0().TOPCENTER, ::BasicHudFactory.getInstance_0().HORIZONTAL, 0, ::BasicColorFactory.getInstance_0().RED);
            }
        }
        return ::jstatic["GameNotificationHud.NULL_GAME_NOTIFICATION"];
    }
    function staticSet_NULL_GAME_NOTIFICATION(value) {
        if (::GameNotificationHud.jclinitstate[0] != 3) ::jclinit(::GameNotificationHud);
        ::jstatic["GameNotificationHud.NULL_GAME_NOTIFICATION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameNotificationHud, ["NULL_GAME_NOTIFICATION"]);
    }
    

    function jinit_GameNotificationHud_4(location, direction, bufferZone, basicColor) {
        if (::GameNotificationHud.jclinitstate[0] != 3) ::jclinit(::GameNotificationHud);
        ::BasicHud.jinit_BasicHud_4.call(this, location, direction, bufferZone, basicColor);
        this.initFields_GameNotificationHud();
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onGameNotificationEvent_1(gameNotificationEvent) {
        if ((this.lastGameNotificationEvent != gameNotificationEvent)) {
            this.lastGameNotificationEvent = gameNotificationEvent;
            this.logUtil.putF_3(gameNotificationEvent.getString_0(), this, this.METHOD_NAME);
        }
        this.add_4(gameNotificationEvent.getString_0(), gameNotificationEvent.getSeconds_0(), gameNotificationEvent.getBasicColorP_0(), gameNotificationEvent.getPermanent_0());
    }
    

    function add_4(string, seconds, basicColor, permanent) {
    }
    

    function processTick_0() {
    }
    

    function paint_1(graphics) {
    }
    

    function clear_0() {
    }
}


