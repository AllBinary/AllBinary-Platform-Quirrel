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

::MediaPlayerUtil <- class(::JObject) {
    static jclassname = "MediaPlayerUtil";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "MediaPlayerUtil"];
    logUtil = null;

    function initFields_MediaPlayerUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_MediaPlayerUtil_0() {
        if (::MediaPlayerUtil.jclinitstate[0] != 3) ::jclinit(::MediaPlayerUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaPlayerUtil();
        return this;
    }
    function staticGet_instance() {
        if (::MediaPlayerUtil.jclinitstate[0] != 3) {
            ::jclinit(::MediaPlayerUtil);
            if (!("MediaPlayerUtil.instance" in ::jstatic)) {
                ::jstatic["MediaPlayerUtil.instance"] <- null;
                ::jstatic["MediaPlayerUtil.instance"] <- ::MediaPlayerUtil().jinit_MediaPlayerUtil_0();
            }
        }
        return ::jstatic["MediaPlayerUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::MediaPlayerUtil.jclinitstate[0] != 3) ::jclinit(::MediaPlayerUtil);
        ::jstatic["MediaPlayerUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MediaPlayerUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MediaPlayerUtil.staticGet_instance();
    }
    

    function waitForMediaPlayer_1(mediaPlayer) {
        local MESSAGE = "Not Stopped Waiting";
        local METHOD_NAME = "wait";
        local index = 0;
        while ((mediaPlayer.isPlaying_0() && (index < 50))) {
            this.logUtil.putF_3(MESSAGE, this, METHOD_NAME);
            ::Thread.sleep_1(100);
            index += (index != 2147483647 ? 1 : -4294967295);
        }
    }
}


