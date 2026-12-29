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
// package org.allbinary.game.ag.layer.hud.basic

::PlayerGameNotificationHud <- class(::GameNotificationHud) {
    static jclassname = "PlayerGameNotificationHud";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic";
    static jinterfaces = " UpdateMyFontInterface ";
    gameTickTimeDelayHelper = null;
    EMPTY_STRING = null;
    displayInfo_pPlayerGameNotificationHud = null;
    timeDelayHelper = null;
    circularIndexUtil = null;
    gameNotification = null;
    permanentGameNotification = null;
    setAndRemoveProcessor = null;
    nextUnremoveableProcessor = null;
    processor = null;
    PERMANENT_GAME_NOTIFICATION = null;
    lastString = null;
    string = null;
    point = null;
    width = 0;

    function initFields_PlayerGameNotificationHud() {
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.displayInfo_pPlayerGameNotificationHud = ::DisplayInfoSingleton.getInstance_0();
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        ;
        this.gameNotification = ::GameNotification().jinit_GameNotification_0();
        this.permanentGameNotification = ::GameNotification().jinit_GameNotification_0();
        this.setAndRemoveProcessor = ::SetAndRemoveProcessor().jinit_SetAndRemoveProcessor_1(this);
        this.nextUnremoveableProcessor = ::NextUnremoveableProcessor().jinit_NextUnremoveableProcessor_1(this);
        this.processor = ::Processor.getInstance_0();
        this.PERMANENT_GAME_NOTIFICATION = "Permanent Game Notification: ";
        this.lastString = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.string = this.EMPTY_STRING;
        this.point = ::CustomGPoint.staticGet_NULL_CUSTOM_POINT();
        ;
    }
    

    function jinit_PlayerGameNotificationHud_4(location, direction, bufferZone, basicColor) {
        ::GameNotificationHud.jinit_GameNotificationHud_4.call(this, location, direction, bufferZone, basicColor);
        this.initFields_PlayerGameNotificationHud();
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(0);
        local gameNotificationEventHandler = ::GameNotificationEventHandler.getInstance_0();
        gameNotificationEventHandler.removeAllListeners_0();
        gameNotificationEventHandler.addListenerInterface_1(this);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        try {
            ::GameNotificationHud.updateMeasurement_1.call(this, graphics);
            local font = graphics.getFont_0();
            this.width = font.stringWidth_1(this.string);
            this.processor.process_0();
            this.processor = ::Processor.getInstance_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getPoint_2(x, y) {
        this.point = ::CustomGPoint.getInstance3_2(0, 0);
        this.point.setX_1(x);
        this.point.setY_1(y);
        return this.point;
    }
    

    function add_4(string, seconds, basicColor, permanent) {
        if (::jcall(permanent, "booleanValue_0")) {
            if ((this.lastString != string)) {
                this.lastString = string;
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.PERMANENT_GAME_NOTIFICATION).append_1(string), "toString_0"), this, this.commonStrings.ADD);
            }
            this.permanentGameNotification.add_3(string, seconds, basicColor);
            this.circularIndexUtil.setSize_1(this.permanentGameNotification.getSize_0());
        } else {
            this.gameNotification.add_3(string, seconds, basicColor);
        }
    }
    

    function processTick_0() {
        if (this.timeDelayHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
            local gameAdState = ::GameAdStateFactory.getInstance_0().getCurrentInstance_0();
            if (gameAdState.isShowingAtLocation_1(this.getLocation_0())) {
                this.offsetY = ::jint(-54);
            } else {
                this.offsetY = 0;
            }
            if ((this.gameNotification.getSize_0() > 0)) {
                this.setAndRemove_0();
            } else if ((this.permanentGameNotification.getSize_0() > 0)) {
                this.setNextUnremoveable_0();
            } else {
                this.string = this.EMPTY_STRING;
            }
        }
    }
    

    function setAndRemove_0() {
        this.string = this.gameNotification.stringList.removeAt_1(0);
        this.processor = this.setAndRemoveProcessor;
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function setAndRemoveProcess_0() {
        this.setX_1((((this.displayInfo_pPlayerGameNotificationHud.getLastWidth_0() - this.width)) >> 1));
        this.point.setX_1(this.getX_0());
        this.point.setY_1(this.getY_0());
        local time = this.gameNotification.timeList.removeAt_1(0);
        local iTime = (::jcall(time, "intValue_0") * 1000);
        if ((iTime == 0)) {
            iTime = 500;
        }
        this.timeDelayHelper.delay = iTime;
        this.setBasicColorP_1(this.gameNotification.colorList.removeAt_1(0));
    }
    

    function setNextUnremoveable_0() {
        local index = this.circularIndexUtil.getIndex_0();
        this.string = this.permanentGameNotification.stringList.objectArray[index];
        this.processor = this.nextUnremoveableProcessor;
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function setNextUnremoveableProcess_0() {
        local index = this.circularIndexUtil.getIndex_0();
        this.setX_1((((this.displayInfo_pPlayerGameNotificationHud.getLastWidth_0() - this.width)) >> 1));
        this.point.setX_1(this.getX_0());
        this.point.setY_1(this.getY_0());
        local time = this.permanentGameNotification.timeList.objectArray[index];
        { let jso1 = this.timeDelayHelper; jso1.delay = (::jcall(time, "intValue_0") * 1000) };
        this.setBasicColorP_1(this.permanentGameNotification.colorList.objectArray[index]);
        this.circularIndexUtil.next_0();
    }
    

    function clear_0() {
        this.gameNotification.clear_0();
        this.permanentGameNotification.clear_0();
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        ::GameNotificationHud.paintString_2.call(this, graphics, this.string);
    }
}


