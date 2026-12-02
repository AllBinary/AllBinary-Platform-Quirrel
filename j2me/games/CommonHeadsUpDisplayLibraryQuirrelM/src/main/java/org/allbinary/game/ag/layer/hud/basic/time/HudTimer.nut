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
// package org.allbinary.game.ag.layer.hud.basic.time

::HudTimer <- class(::JObject) {
    static jclassname = "HudTimer";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic.time";
    static jinterfaces = " ";
    startTime = 0;
    hundredthTime = 0;
    maxTime = 0;
    modifier = 0;
    hundrethsString = null;
    totalDigits = 0;
    primitiveLongUtil = null;
    MAX = null;
    gameTickTimeDelayHelper = null;

    function initFields_HudTimer() {
        this.startTime = ::jint(-1);
        this.hundredthTime = 0;
        ;
        this.modifier = 0;
        this.hundrethsString = ::PrimitiveLongSingleton.getInstance_0().ZERO;
        this.totalDigits = 1;
        ;
        this.MAX = ['L', 'O', 'L'];
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
    }
    

    function jinit_HudTimer_1(maxTime) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HudTimer();
        this.primitiveLongUtil = ::PrimitiveLongUtil.createPowerOfTen_1(maxTime);
        this.maxTime = maxTime;
        return this;
    }
    

    function start_0() {
        this.hundredthTime = 0;
        this.startTime = this.gameTickTimeDelayHelper.startTime;
    }
    

    function get_0() {
        return this.hundredthTime;
    }
    

    function update_0() {
        local lastLowerTime = this.hundredthTime;
        local currentTime = ((((this.modifier + this.gameTickTimeDelayHelper.startTime)) - this.startTime));
        if ((currentTime < 0)) {
            currentTime = 0;
        }
        this.hundredthTime = (currentTime / 100);
        if ((this.hundredthTime >= this.maxTime)) {
            if ((this.startTime > 0)) {
                this.hundrethsString = this.MAX;
            }
        } else if ((lastLowerTime != this.hundredthTime)) {
            this.hundrethsString = this.primitiveLongUtil.getCharArray_1(::jint(this.hundredthTime));
            this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits_0();
        }
    }
    

    function reduce_1(value) {
        this.modifier = (this.modifier - value);
    }
    

    function add_1(value) {
        this.modifier = (this.modifier + value);
    }
    

    function getTimeChars_0() {
        return this.hundrethsString;
    }
    

    function getCurrentTotalDigits_0() {
        return this.totalDigits;
    }
}


