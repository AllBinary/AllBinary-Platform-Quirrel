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

//J2SEMediaMIDPMinimalJavaLibrary
::AllBinaryMediaManager <- class(::JObject) {
    static jclassname = "AllBinaryMediaManager";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_AllBinaryMediaManager() {
    }
    function staticGet_THIS() {
        if (!("AllBinaryMediaManager.THIS" in ::jstatic)) {
            ::jstatic["AllBinaryMediaManager.THIS"] <- null;
            ::jstatic["AllBinaryMediaManager.THIS"] <- "AllBinaryMediaManagerPC";
        }
        return ::jstatic["AllBinaryMediaManager.THIS"];
    }
    function staticSet_THIS(value) {
        ::jstatic["AllBinaryMediaManager.THIS"] <- value;
        return value;
    };
    function staticGet_CREATE_PLAYER() {
        if (!("AllBinaryMediaManager.CREATE_PLAYER" in ::jstatic)) {
            ::jstatic["AllBinaryMediaManager.CREATE_PLAYER"] <- null;
            ::jstatic["AllBinaryMediaManager.CREATE_PLAYER"] <- "createPlayer";
        }
        return ::jstatic["AllBinaryMediaManager.CREATE_PLAYER"];
    }
    function staticSet_CREATE_PLAYER(value) {
        ::jstatic["AllBinaryMediaManager.CREATE_PLAYER"] <- value;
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
        if ((((resource != null) && (::Manager.staticGet_TONE_DEVICE_LOCATOR() != null)) && ::jcall(resource, "startsWith_1", ::Manager.staticGet_TONE_DEVICE_LOCATOR()))) {
            return ::AllBinaryMediaManager.createPlayerFromInputStream_2(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(::NullUtil.getInstance_0().NULL_BYTE_ARRAY), ::jcall(::AudioContentTypeDataFactory.getInstance_0().MIME_AUDIO_TONE, "getName_0"));
        } else if (::Features.getInstance_0().isFeature_1(::GameFeatureFactory.getInstance_0().SOUND)) {
            try {
                local inputStream = ::jcall(::ResourceUtil.getInstance_0(), "getResourceAsStream_1", resource);
                local bufferedInputStream = ::BufferedInputStream().jinit_BufferedInputStream_1(inputStream);
                return ::PCClipWavPlayer().jinit_PCClipWavPlayer_1(bufferedInputStream);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                local logUtil = ::LogUtil.getInstance_0();
                local commonString = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonString.EXCEPTION, ::AllBinaryMediaManager.staticGet_THIS(), ::AllBinaryMediaManager.staticGet_CREATE_PLAYER(), e);
                return ::NoPlayer.staticGet_NO_PLAYER();
                } else {
                    throw jcaught0;
                }
            }
        } else {
            return ::NoPlayer.staticGet_NO_PLAYER();
        }
    }
    

    function createPlayerFromInputStream_2(stream, type_) {
        throw ::MediaException().jinit_MediaException_1("No Impl");
    }
    

    function playTone_3(frequency, time, volume) {
        throw ::MediaException().jinit_MediaException_1("No Impl");
    }
    

    function isInitialized_0() {
        return true;
    }
}


