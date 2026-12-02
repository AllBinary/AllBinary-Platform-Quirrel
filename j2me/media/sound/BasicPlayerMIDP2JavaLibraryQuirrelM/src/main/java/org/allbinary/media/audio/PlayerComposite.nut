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
// package org.allbinary.media.audio

//BasicPlayerMIDP2
::PlayerComposite <- class(::JObject) {
    static jclassname = "PlayerComposite";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " Controllable Player ";
    logUtil = null;
    commonStrings = null;
    player = null;
    timeElapsedHelper = null;
    gameTickTimeDelayHelper = null;

    function initFields_PlayerComposite() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.timeElapsedHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
    }
    

    function jinit_PlayerComposite_2(player, repeatTime) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlayerComposite();
        this.player = player;
        this.timeElapsedHelper.delay = repeatTime;
        return this;
    }
    

    function addPlayerListener_1(playerListener) {
        this.player.addPlayerListener_1(playerListener);
    }
    

    function removePlayerListener_1(playerListener) {
        this.player.removePlayerListener_1(playerListener);
    }
    

    function close_0() {
        this.player.close_0();
    }
    

    function deallocate_0() {
        this.player.deallocate_0();
    }
    

    function getContentType_0() {
        return this.player.getContentType_0();
    }
    

    function getDuration_0() {
        return this.player.getDuration_0();
    }
    

    function getMediaTime_0() {
        return this.player.getMediaTime_0();
    }
    

    function getTimeBase_0() {
        return (this.player).getTimeBase_0();
    }
    

    function setTimeBase_1(timeBase) {
        (this.player).setTimeBase_1(timeBase);
    }
    

    function prefetch_0() {
        try {
            this.player.prefetch_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "prefetch", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function realize_0() {
        try {
            this.player.realize_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "realize", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getState_0() {
        return this.player.getState_0();
    }
    

    function setLoopCount_1(count) {
        this.player.setLoopCount_1(count);
    }
    

    function setMediaTime_1(now) {
        try {
            return this.player.setMediaTime_1(now);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setMediaTime", e);
            return ::jint(-1);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function start_0() {
        try {
            if (this.timeElapsedHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
                this.player.start_0();
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function stop_0() {
        try {
            this.player.stop_0();
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "stop", e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getControl_1(controlType) {
        return this.player.getControl_1(controlType);
    }
    

    function getControls_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setVolume_2(leftVolume, rightVolume) {
        local controllable2 = (this.player);
        controllable2.setVolume_2(leftVolume, rightVolume);
    }
    

    function getPlayerP_0() {
        return this.player;
    }
}


