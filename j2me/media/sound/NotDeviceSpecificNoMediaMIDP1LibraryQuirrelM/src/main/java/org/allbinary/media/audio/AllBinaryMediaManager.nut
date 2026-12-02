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

//NotDeviceSpecificNoMediaMIDP1Library
::AllBinaryMediaManager <- class(::JObject) {
    static jclassname = "AllBinaryMediaManager";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_AllBinaryMediaManager() {
    }
    function staticGet_THIS() {
        if (!("AllBinaryMediaManager.THIS" in ::jstatic)) {
            ::jstatic["AllBinaryMediaManager.THIS"] <- null;
            ::jstatic["AllBinaryMediaManager.THIS"] <- "AllBinaryMediaManagerNoMediaMIDP1";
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
    

    function createPlayerFromInputStream_2(stream, type_) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonString = ::CommonStrings.getInstance_0();
        logUtil.putF_3(commonString.START, ::AllBinaryMediaManager.staticGet_THIS(), "creatPlayer(InputStream)");
        return ::NoPlayer.staticGet_NO_PLAYER();
    }
    

    function createPlayer_1(locator) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonString = ::CommonStrings.getInstance_0();
        logUtil.putF_3(commonString.START, ::AllBinaryMediaManager.staticGet_THIS(), "creatPlayer(locator)");
        return ::NoPlayer.staticGet_NO_PLAYER();
    }
    

    function playTone_3(frequency, time, volume) {
    }
    

    function getSupportedContentTypes_1(protocol) {
        return ::StringUtil.getInstance_0().getArrayInstance_0();
    }
    

    function getSupportedProtocols_1(content_type) {
        return ::StringUtil.getInstance_0().getArrayInstance_0();
    }
}


