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

::NullAudioFormat <- class(::JObject) {
    static jclassname = "NullAudioFormat";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_NullAudioFormat() {
    }

    function jinit_NullAudioFormat_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullAudioFormat();
        return this;
    }
    function staticGet_NULL_AUDIO_FORMAT() {
        if (!("NullAudioFormat.NULL_AUDIO_FORMAT" in ::jstatic)) {
            ::jstatic["NullAudioFormat.NULL_AUDIO_FORMAT"] <- null;
            ::jstatic["NullAudioFormat.NULL_AUDIO_FORMAT"] <- ::AudioFormat().jinit_AudioFormat_7(::AudioFormat.staticGet_Encoding().PCM_UNSIGNED, ::jtofloat(0.0), 0, 0, 0, ::jtofloat(0.0), false);
        }
        return ::jstatic["NullAudioFormat.NULL_AUDIO_FORMAT"];
    }
    function staticSet_NULL_AUDIO_FORMAT(value) {
        ::jstatic["NullAudioFormat.NULL_AUDIO_FORMAT"] <- value;
        return value;
    };
}


