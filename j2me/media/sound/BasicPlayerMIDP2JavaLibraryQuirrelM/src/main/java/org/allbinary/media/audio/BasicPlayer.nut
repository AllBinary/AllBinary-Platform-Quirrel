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

//BasicPlayerMIDP2JavaLibrary
::BasicPlayer <- class(::JObject) {
    static jclassname = "BasicPlayer";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " Player TimeBaseInterface Controllable2 ";
    listenersList = null;
    timeBase = null;
    stateP = 0;
    loopCountP = 0;

    function initFields_BasicPlayer() {
        this.listenersList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.timeBase = null;
        this.stateP = 0;
        this.loopCountP = 0;
    }
    function staticGet_CONTROL_TYPE() {
        if (!("BasicPlayer.CONTROL_TYPE" in ::jstatic)) {
            ::jstatic["BasicPlayer.CONTROL_TYPE"] <- null;
            ::jstatic["BasicPlayer.CONTROL_TYPE"] <- "ToneControl";
        }
        return ::jstatic["BasicPlayer.CONTROL_TYPE"];
    }
    function staticSet_CONTROL_TYPE(value) {
        ::jstatic["BasicPlayer.CONTROL_TYPE"] <- value;
        return value;
    };
    

    function jinit_BasicPlayer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicPlayer();
        this.setLoopCount_1(0);
        this.setState_1(::Player.staticGet_UNREALIZED());
        return this;
    }
    

    function getContentType_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function getControl_1(controlType) {
        return ::NullControl().jinit_NullControl_0();
    }
    

    function getControls_0() {
        return ::jnewarray(0, null);
    }
    

    function close_0() {
    }
    

    function addPlayerListener_1(playerListener) {
        if (!::jcall(this.listenersList, "contains_1", playerListener)) {
            this.listenersList.add_1(playerListener);
        }
    }
    

    function removePlayerListener_1(playerListener) {
        this.listenersList.remove_1(playerListener);
    }
    

    function getState_0() {
        return this.stateP;
    }
    

    function setState_1(state) {
        this.stateP = state;
    }
    

    function getDuration_0() {
        return 0;
    }
    

    function getMediaTime_0() {
        return 0;
    }
    

    function getTimeBase_0() {
        return this.timeBase;
    }
    

    function setTimeBase_1(timeBase) {
        this.timeBase = timeBase;
    }
    

    function deallocate_0() {
    }
    

    function prefetch_0() {
    }
    

    function realize_0() {
    }
    

    function setLoopCount_1(count) {
        this.loopCountP = count;
    }
    

    function getLoopCount_0() {
        return this.loopCountP;
    }
    

    function setMediaTime_1(now) {
        return 0;
    }
    

    function start_0() {
        this.setState_1(::Player.staticGet_STARTED());
    }
    

    function stop_0() {
        this.setState_1(::Player.staticGet_PREFETCHED());
    }
    

    function setVolume_2(leftVolume, rightVolume) {
    }
}


