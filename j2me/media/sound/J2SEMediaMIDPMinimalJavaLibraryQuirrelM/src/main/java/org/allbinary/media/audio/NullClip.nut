/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::NullClip <- class(::JObject) {
    static jclassname = "NullClip";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " Clip ";
    static jclinitstate = [0, "NullClip"];

    function initFields_NullClip() {
    }

    function jinit_NullClip_0() {
        if (::NullClip.jclinitstate[0] != 3) ::jclinit(::NullClip);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullClip();
        return this;
    }
    function staticGet_NULL_CONTROL() {
        if (::NullClip.jclinitstate[0] != 3) {
            ::jclinit(::NullClip);
            if (!("NullClip.NULL_CONTROL" in ::jstatic)) {
                ::jstatic["NullClip.NULL_CONTROL"] <- null;
                ::jstatic["NullClip.NULL_CONTROL"] <- ::NullJ2SEControl().jinit_NullJ2SEControl_1(::BooleanControl.staticGet_Type().MUTE);
            }
        }
        return ::jstatic["NullClip.NULL_CONTROL"];
    }
    function staticSet_NULL_CONTROL(value) {
        if (::NullClip.jclinitstate[0] != 3) ::jclinit(::NullClip);
        ::jstatic["NullClip.NULL_CONTROL"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullClip, ["NULL_CONTROL"]);
    }
    

    function open_4(format, data, offset, bufferSize) {
    }
    

    function open_1(stream) {
    }
    

    function getFrameLength_0() {
        return 0;
    }
    

    function getMicrosecondLength_0() {
        return 0;
    }
    

    function setFramePosition_1(frames) {
    }
    

    function setMicrosecondPosition_1(microseconds) {
    }
    

    function setLoopPoints_2(start, end) {
    }
    

    function loop_1(count) {
    }
    

    function drain_0() {
    }
    

    function flush_0() {
    }
    

    function start_0() {
    }
    

    function stop_0() {
    }
    

    function isRunning_0() {
        return false;
    }
    

    function isActive_0() {
        return false;
    }
    

    function getFormat_0() {
        return ::NullAudioFormat.staticGet_NULL_AUDIO_FORMAT();
    }
    

    function getBufferSize_0() {
        return 0;
    }
    

    function available_0() {
        return 0;
    }
    

    function getFramePosition_0() {
        return 0;
    }
    

    function getLongFramePosition_0() {
        return 0;
    }
    

    function getMicrosecondPosition_0() {
        return 0;
    }
    

    function getLevel_0() {
        return ::jtofloat(0.0);
    }
    

    function getLineInfo_0() {
        return ::Info().jinit_Info_2(::jgetclass(this), ::NullAudioFormat.staticGet_NULL_AUDIO_FORMAT());
    }
    

    function open_0() {
    }
    

    function close_0() {
    }
    

    function isOpen_0() {
        return false;
    }
    

    function getControls_0() {
        return ::jnewarray(0, null);
    }
    

    function isControlSupported_1(control) {
        return false;
    }
    

    function getControl_1(control) {
        return ::NullClip.staticGet_NULL_CONTROL();
    }
    

    function addLineListener_1(listener) {
    }
    

    function removeLineListener_1(listener) {
    }
}


