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
// package org.allbinary.game.input

::TextNotificationUtil <- class(::JObject) {
    static jclassname = "TextNotificationUtil";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "TextNotificationUtil"];
    TWO = null;
    FALSE = null;
    gameNotificationEventHandler = null;

    function initFields_TextNotificationUtil() {
        this.TWO = ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(2);
        this.FALSE = ::BooleanFactory.getInstance_0().FALSE;
        this.gameNotificationEventHandler = ::GameNotificationEventHandler.getInstance_0();
    }

    function jinit_TextNotificationUtil_0() {
        if (::TextNotificationUtil.jclinitstate[0] != 3) ::jclinit(::TextNotificationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TextNotificationUtil();
        return this;
    }
    function staticGet_instance() {
        if (::TextNotificationUtil.jclinitstate[0] != 3) {
            ::jclinit(::TextNotificationUtil);
            if (!("TextNotificationUtil.instance" in ::jstatic)) {
                ::jstatic["TextNotificationUtil.instance"] <- null;
                ::jstatic["TextNotificationUtil.instance"] <- ::TextNotificationUtil().jinit_TextNotificationUtil_0();
            }
        }
        return ::jstatic["TextNotificationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TextNotificationUtil.jclinitstate[0] != 3) ::jclinit(::TextNotificationUtil);
        ::jstatic["TextNotificationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TextNotificationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TextNotificationUtil.staticGet_instance();
    }
    

    function fireError_1(message) {
        ::PrimaryPlayerQueueFactory.getInstance_0().add_1(::ErrorSound.getInstance_0());
        this.fire_1(message);
    }
    

    function fireNew_1(message) {
        ::PrimaryPlayerQueueFactory.getInstance_0().add_1(::SelectSound.getInstance_0());
        this.fire_1(message);
    }
    

    function fireSuccess_1(message) {
        ::PrimaryPlayerQueueFactory.getInstance_0().add_1(::SelectSound.getInstance_0());
        this.fire_1(message);
    }
    

    function fire_1(message) {
        local gameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, message, this.TWO, ::BasicColorFactory.getInstance_0().RED, this.FALSE);
        this.gameNotificationEventHandler.fireEvent_1(gameNotificationEvent);
    }
}


