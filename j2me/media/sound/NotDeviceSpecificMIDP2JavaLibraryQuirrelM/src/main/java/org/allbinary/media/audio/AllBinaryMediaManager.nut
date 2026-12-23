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

//NotDeviceSpecificMIDP2JavaLibrary
::AllBinaryMediaManager <- class(::JObject) {
    static jclassname = "AllBinaryMediaManager";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_AllBinaryMediaManager() {
    }
    function staticGet_THIS() {
        if (!("AllBinaryMediaManager.THIS" in ::jstatic)) {
            ::jstatic["AllBinaryMediaManager.THIS"] <- null;
            ::jstatic["AllBinaryMediaManager.THIS"] <- "AllBinaryMediaManagerNoMIPD2";
        }
        return ::jstatic["AllBinaryMediaManager.THIS"];
    }
    function staticSet_THIS(value) {
        ::jstatic["AllBinaryMediaManager.THIS"] <- value;
        return value;
    };
    

    function jinit_AllBinaryMediaManager_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryMediaManager();
        return this;
    }
    

    function isMuted_0() {
        return false;
    }
    

    function setMuted_1(aMuted) {
    }
    

    function update_0() {
        return true;
    }
    

    function init_1(soundsFactoryInterface) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonString = ::CommonStrings.getInstance_0();
        logUtil.putF_3(commonString.START, ::AllBinaryMediaManager.staticGet_THIS(), commonString.INIT);
        ::ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Media Manager");
        ::Sounds().jinit_Sounds_1(soundsFactoryInterface).init_0();
    }
    

    function shutdown_1(soundsFactoryInterface) {
        ::Sounds().jinit_Sounds_1(soundsFactoryInterface).stopAll_0();
        ::Sounds().jinit_Sounds_1(soundsFactoryInterface).closeAll_0();
        ::TsUtil.getInstance_0().gc_0();
    }
    

    function createPlayer_1(resource) {
        if (::Features.getInstance_0().isFeature_1(::GameFeatureFactory.getInstance_0().SOUND)) {
            if ((::jcall(::TsUtil.getInstance_0(), "compareTo_2", resource, ::Manager.staticGet_TONE_DEVICE_LOCATOR()) == 0)) {
                return ::Manager.createPlayer_1(resource);
            } else {
                local inputStream = ::jcall(::ResourceUtil.getInstance_0(), "getResourceAsStream_1", resource);
                return ::MIDPUtil.getInstance_0().createPlayerFromInputStream_2(inputStream, ::jcall(::AudioContentTypeDataFactory.getInstance_0().MIME_AUDIO_WAV, "getName_0"));
            }
        } else {
            return ::NoPlayer.staticGet_NO_PLAYER();
        }
    }
    

    function playTone_3(frequency, time, volume) {
        if (::Features.getInstance_0().isFeature_1(::GameFeatureFactory.getInstance_0().SOUND)) {
            ::Manager.playTone_3(frequency, time, volume);
        }
    }
}


