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

::AndroidMediaPlayerWrapper <- class(::BasicPlayer) {
    static jclassname = "AndroidMediaPlayerWrapper";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidMediaPlayerWrapper"];
    logUtil = null;
    mediaPlayer = null;

    function initFields_AndroidMediaPlayerWrapper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.mediaPlayer = ::NullAndroidCanvas.staticGet_NULL_MEDIA_PLAYER();
    }
    function staticGet_NULL_ANDROID_MEDIA_PLAYER_WRAPPER() {
        if (::AndroidMediaPlayerWrapper.jclinitstate[0] != 3) {
            ::jclinit(::AndroidMediaPlayerWrapper);
            if (!("AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER" in ::jstatic)) {
                ::jstatic["AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER"] <- null;
                ::jstatic["AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER"] <- ::AndroidMediaPlayerWrapper.createPlayerWrapper_0();
            }
        }
        return ::jstatic["AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER"];
    }
    function staticSet_NULL_ANDROID_MEDIA_PLAYER_WRAPPER(value) {
        if (::AndroidMediaPlayerWrapper.jclinitstate[0] != 3) ::jclinit(::AndroidMediaPlayerWrapper);
        ::jstatic["AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidMediaPlayerWrapper, ["NULL_ANDROID_MEDIA_PLAYER_WRAPPER"]);
    }
    

    function createPlayerWrapper_0() {
        if (::AndroidMediaPlayerWrapper.jclinitstate[0] != 3) ::jclinit(::AndroidMediaPlayerWrapper);
        try {
            return ::AndroidMediaPlayerWrapper().jinit_AndroidMediaPlayerWrapper_1(::StringUtil.getInstance_0().EMPTY_STRING);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw ::RuntimeException().jinit_RuntimeException_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function jinit_AndroidMediaPlayerWrapper_1(resource) {
        if (::AndroidMediaPlayerWrapper.jclinitstate[0] != 3) ::jclinit(::AndroidMediaPlayerWrapper);
        ::BasicPlayer.jinit_BasicPlayer_0.call(this);
        this.initFields_AndroidMediaPlayerWrapper();
        try {
            if ((resource == ::StringUtil.getInstance_0().EMPTY_STRING)) {
            } else {
                local resourceUtil = ::ResourceUtil.getInstance_0();
                local mediaPlayer = ::MediaPlayer.create_2(resourceUtil.getContext_0(), ::jcall(resourceUtil.getResourceId_1(resource), "intValue_0"));
                if ((mediaPlayer == null)) {
                    throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Failed to create media player for: ").append_1(resource).append_1(" with id: ").append_1(::jcall(resourceUtil.getResourceId_1(resource), "toString_0")), "toString_0"));
                }
                this.setMediaPlayer_1(mediaPlayer);
                this.mediaPlayer.setLooping_1(false);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + resource), this, this.commonStrings.CONSTRUCTOR, e);
            throw e;
            } else {
                throw jcaught1;
            }
        }
        return this;
    }
    

    function setLoopCount_1(count) {
        ::BasicPlayer.setLoopCount_1.call(this, count);
        if (((this.mediaPlayer != ::NullAndroidCanvas.staticGet_NULL_MEDIA_PLAYER()) && (this.mediaPlayer != null))) {
            if ((count == 0)) {
                this.mediaPlayer.setLooping_1(false);
            } else {
            }
        }
    }
    

    function addPlayerListener_1(playerListener) {
        ::BasicPlayer.addPlayerListener_1.call(this, playerListener);
    }
    

    function removePlayerListener_1(playerListener) {
        ::BasicPlayer.removePlayerListener_1.call(this, playerListener);
    }
    

    function getState_0() {
        if (this.mediaPlayer.isPlaying_0()) {
            return ::Player.staticGet_STARTED();
        } else {
            return ::Player.staticGet_PREFETCHED();
        }
    }
    

    function close_0() {
        try {
            this.mediaPlayer.release_0();
            this.mediaPlayer = ::NullAndroidCanvas.staticGet_NULL_MEDIA_PLAYER();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function start_0() {
        try {
            if (this.mediaPlayer.isPlaying_0()) {
                this.mediaPlayer.pause_0();
                this.mediaPlayer.seekTo_1(0);
            }
            this.mediaPlayer.start_0();
            ::BasicPlayer.start_0.call(this);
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
            this.mediaPlayer.stop_0();
            this.mediaPlayer.prepare_0();
            ::BasicPlayer.stop_0.call(this);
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
    

    function update_1(event) {
        this.logUtil.putF_3(("LineEvent: " + event), this, this.commonStrings.UPDATE);
        local size = this.listenersList.size_0();
        for (local index = 0; (index < size); index++) {
            local listener = this.listenersList.objectArray[index];
            listener.playerUpdate_3(this, event, ::NullUtil.getInstance_0().NULL_OBJECT);
        }
    }
    

    function setVolume_2(leftVolume, rightVolume) {
        this.mediaPlayer.setVolume_2(::jtofloat(::jfdiv((::jtofloat(leftVolume)), ::jtofloat(100.0))), ::jtofloat(::jfdiv((::jtofloat(rightVolume)), ::jtofloat(100.0))));
    }
    

    function getDuration_0() {
        return this.mediaPlayer.getDuration_0();
    }
    

    function setMediaPlayer_1(mediaPlayer) {
        this.mediaPlayer = mediaPlayer;
    }
    

    function getMediaPlayer_0() {
        return this.mediaPlayer;
    }
}


