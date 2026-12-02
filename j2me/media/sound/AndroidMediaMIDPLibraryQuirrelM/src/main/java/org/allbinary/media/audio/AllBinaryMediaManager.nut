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

//AndroidMediaMIDPLibrary
::AllBinaryMediaManager <- class(::JObject) {
    static jclassname = "AllBinaryMediaManager";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_AllBinaryMediaManager() {
    }
    function staticGet_THIS() {
        if (!("AllBinaryMediaManager.THIS" in ::jstatic)) {
            ::jstatic["AllBinaryMediaManager.THIS"] <- null;
            ::jstatic["AllBinaryMediaManager.THIS"] <- "AllBinaryMediaManagerAndroid";
        }
        return ::jstatic["AllBinaryMediaManager.THIS"];
    }
    function staticSet_THIS(value) {
        ::jstatic["AllBinaryMediaManager.THIS"] <- value;
        return value;
    };
    function staticGet_mostUsedTotal() {
        if (!("AllBinaryMediaManager.mostUsedTotal" in ::jstatic)) {
            ::jstatic["AllBinaryMediaManager.mostUsedTotal"] <- 0;
            ::jstatic["AllBinaryMediaManager.mostUsedTotal"] <- 0;
        }
        return ::jstatic["AllBinaryMediaManager.mostUsedTotal"];
    }
    function staticSet_mostUsedTotal(value) {
        ::jstatic["AllBinaryMediaManager.mostUsedTotal"] <- value;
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
        ::AllBinaryMediaManager.shutdown_1(soundsFactoryInterface);
        ::ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Media Manager");
        ::TsUtil.getInstance_0().gc_0();
        ::Sounds().jinit_Sounds_1(soundsFactoryInterface).init_0();
        logUtil.putF_3(commonString.END, ::AllBinaryMediaManager.staticGet_THIS(), commonString.INIT);
    }
    

    function shutdown_1(soundsFactoryInterface) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonString = ::CommonStrings.getInstance_0();
        logUtil.putF_3(commonString.START, ::AllBinaryMediaManager.staticGet_THIS(), "shutdown");
        if (soundsFactoryInterface.isInitialized_0()) {
            ::Sounds().jinit_Sounds_1(soundsFactoryInterface).stopAll_0();
            local soundInterfaceArray = soundsFactoryInterface.getSoundInterfaceArray_0();
            local player = null;
            local player2 = null;
            local androidMediaPlayerWrapper = null;
            for (local i = 0; (i < soundInterfaceArray.len()); i++) {
                if ((soundInterfaceArray[i] != null)) {
                    player = soundInterfaceArray[i].getPlayerP_0();
                    if ((player != null)) {
                        player2 = (player).getPlayerP_0();
                        if (::jinstanceof(player2, "AndroidMediaPlayerWrapper")) {
                            androidMediaPlayerWrapper = player2;
                            ::MediaPlayerUtil.getInstance_0().waitForMediaPlayer_1(androidMediaPlayerWrapper.getMediaPlayer_0());
                        } else {
                            throw ::Exception().jinit_Exception_1(("Unknown Property Player: " + ::jcall(::jgetclass(player), "getName_0")));
                        }
                    }
                }
            }
            ::Sounds().jinit_Sounds_1(soundsFactoryInterface).closeAll_0();
            ::TsUtil.getInstance_0().gc_0();
            soundsFactoryInterface.setInitialized_1(false);
            ::AllBinaryMediaManager.staticSet_mostUsedTotal(0);
        }
        logUtil.putF_3(commonString.START, ::AllBinaryMediaManager.staticGet_THIS(), "shutdown");
    }
    

    function createPlayer_1(resource) {
        ::AllBinaryMediaManager.staticSet_mostUsedTotal(::jint(::AllBinaryMediaManager.staticGet_mostUsedTotal() + 1));
        local logUtil = ::LogUtil.getInstance_0();
        if (::Features.getInstance_0().isFeature_1(::GameFeatureFactory.getInstance_0().SOUND)) {
            try {
                return ::AndroidMediaPlayerWrapper().jinit_AndroidMediaPlayerWrapper_1(resource);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                logUtil.put_4((("Could not create AndroidMediaPlayerWrapper using NoPlayer at " + ::CommonLabels.getInstance_0().TOTAL_LABEL) + ::jstr(::AllBinaryMediaManager.staticGet_mostUsedTotal())), ::AllBinaryMediaManager.staticGet_THIS(), "createPlayer", e);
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
        throw ::MediaException().jinit_MediaException_1("No Input Stream Player");
    }
    

    function playTone_3(frequency, time, volume) {
        throw ::MediaException().jinit_MediaException_1("No Tone Player");
    }
    

    function isInitialized_0() {
        return true;
    }
}


