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
// package org.allbinary.game.layer.hud.event

::GameNotificationEvent <- class(::AllBinaryEventObject) {
    static jclassname = "GameNotificationEvent";
    static jpackage = "org.allbinary.game.layer.hud.event";
    static jinterfaces = " ";
    string = null;
    seconds = null;
    basicColor = null;
    removeable = null;

    function initFields_GameNotificationEvent() {
        this.string = ::StringUtil.getInstance_0().EMPTY_STRING;
        ;
        this.basicColor = ::BasicColorFactory.getInstance_0().BLACK;
        ;
    }
    

    function jinit_GameNotificationEvent_5(anyType, string, seconds, basicColor, permanent) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_GameNotificationEvent();
        this.setString_1(string);
        this.seconds = seconds;
        this.setBasicColorP_1(basicColor);
        this.removeable = permanent;
        return this;
    }
    

    function getString_0() {
        return this.string;
    }
    

    function getSeconds_0() {
        return this.seconds;
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
    

    function getPermanent_0() {
        return this.removeable;
    }
    

    function setString_1(string) {
        this.string = string;
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
    }
}


