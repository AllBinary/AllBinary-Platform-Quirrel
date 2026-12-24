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

::NoGameNotificationHudSingleton <- class(::JObject) {
    static jclassname = "NoGameNotificationHudSingleton";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic.notification";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoGameNotificationHudSingleton"];
    logUtil = null;
    gameNotificationHud = null;

    function initFields_NoGameNotificationHudSingleton() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.gameNotificationHud = ::GameNotificationHud.staticGet_NULL_GAME_NOTIFICATION();
    }
    function staticGet_instance() {
        if (::NoGameNotificationHudSingleton.jclinitstate[0] != 3) {
            ::jclinit(::NoGameNotificationHudSingleton);
            if (!("NoGameNotificationHudSingleton.instance" in ::jstatic)) {
                ::jstatic["NoGameNotificationHudSingleton.instance"] <- null;
                ::jstatic["NoGameNotificationHudSingleton.instance"] <- ::NoGameNotificationHudSingleton().jinit_NoGameNotificationHudSingleton_0();
            }
        }
        return ::jstatic["NoGameNotificationHudSingleton.instance"];
    }
    function staticSet_instance(value) {
        if (::NoGameNotificationHudSingleton.jclinitstate[0] != 3) ::jclinit(::NoGameNotificationHudSingleton);
        ::jstatic["NoGameNotificationHudSingleton.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoGameNotificationHudSingleton, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NoGameNotificationHudSingleton.staticGet_instance();
    }
    

    function jinit_NoGameNotificationHudSingleton_0() {
        if (::NoGameNotificationHudSingleton.jclinitstate[0] != 3) ::jclinit(::NoGameNotificationHudSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoGameNotificationHudSingleton();
        try {
            local basicHudFactory = ::BasicHudFactory.getInstance_0();
            this.gameNotificationHud = ::NoGameGameNotificationHud().jinit_NoGameGameNotificationHud_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function getGameNotificationHud_0() {
        return this.gameNotificationHud;
    }
}


