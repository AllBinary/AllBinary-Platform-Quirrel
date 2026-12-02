// Generated Code Do Not Modify
// package org.allbinary.media.audio

::AndroidMediaPlayerWrapperListener <- class(::JObject) {
    static jclassname = "AndroidMediaPlayerWrapperListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    androidMediaPlayerWrapper = null;
    mOnBufferingUpdateListener = null;
    mOnPreparedListener = null;
    mOnErrorListener = null;
    mOnCompletionListener = null;

    function initFields_AndroidMediaPlayerWrapperListener() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.androidMediaPlayerWrapper = ::AndroidMediaPlayerWrapper.staticGet_NULL_ANDROID_MEDIA_PLAYER_WRAPPER();
        this.mOnBufferingUpdateListener = ::AndroidMediaPlayerOnBufferingUpdateListener().jinit_AndroidMediaPlayerOnBufferingUpdateListener_1(this);
        this.mOnPreparedListener = ::AndroidMediaPlayerOnPreparedListener().jinit_AndroidMediaPlayerOnPreparedListener_1(this);
        this.mOnErrorListener = ::AndroidMediaPlayerOnErrorListener().jinit_AndroidMediaPlayerOnErrorListener_1(this);
        this.mOnCompletionListener = ::AndroidMediaPlayerOnCompletionListener().jinit_AndroidMediaPlayerOnCompletionListener_1(this);
    }
    

    function jinit_AndroidMediaPlayerWrapperListener_1(androidMediaPlayerWrapper) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidMediaPlayerWrapperListener();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            this.androidMediaPlayerWrapper = androidMediaPlayerWrapper;
            local mediaPlayer = androidMediaPlayerWrapper.getMediaPlayer_0();
            mediaPlayer.setOnCompletionListener_1(this.mOnCompletionListener);
            mediaPlayer.setOnBufferingUpdateListener_1(this.mOnBufferingUpdateListener);
            mediaPlayer.setOnPreparedListener_1(this.mOnPreparedListener);
            mediaPlayer.setOnErrorListener_1(this.mOnErrorListener);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
}

::MediaPlayerOnBufferingUpdateListener <- class(::JObject) {
    static jclassname = "MediaPlayerOnBufferingUpdateListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " OnBufferingUpdateListener ";

    function initFields_MediaPlayerOnBufferingUpdateListener() {
    }

    function jinit_MediaPlayerOnBufferingUpdateListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaPlayerOnBufferingUpdateListener();
        return this;
    }
        

        function onBufferingUpdate_2(mediaPlayer, i) {
        }
}

::MediaPlayerOnPreparedListener <- class(::JObject) {
    static jclassname = "MediaPlayerOnPreparedListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " OnPreparedListener ";

    function initFields_MediaPlayerOnPreparedListener() {
    }

    function jinit_MediaPlayerOnPreparedListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaPlayerOnPreparedListener();
        return this;
    }
        

        function onPrepared_1(mp) {
        }
}

::MediaPlayerOnErrorListener <- class(::JObject) {
    static jclassname = "MediaPlayerOnErrorListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " OnErrorListener ";

    function initFields_MediaPlayerOnErrorListener() {
    }

    function jinit_MediaPlayerOnErrorListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaPlayerOnErrorListener();
        return this;
    }
        

        function onError_3(mp, what, extra) {
            return false;
        }
}

::MediaPlayerOnCompletionListener <- class(::JObject) {
    static jclassname = "MediaPlayerOnCompletionListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " OnCompletionListener ";

    function initFields_MediaPlayerOnCompletionListener() {
    }

    function jinit_MediaPlayerOnCompletionListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaPlayerOnCompletionListener();
        return this;
    }
        

        function onCompletion_1(mp) {
        }
}

::AndroidMediaPlayerOnBufferingUpdateListener <- class(::MediaPlayerOnBufferingUpdateListener) {
    static jclassname = "AndroidMediaPlayerOnBufferingUpdateListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    ON_BUFFERING_UPDATE = null;
    androidMediaPlayerWrapperListener = null;

    function initFields_AndroidMediaPlayerOnBufferingUpdateListener() {
            this.ON_BUFFERING_UPDATE = "onBufferingUpdate()";
            ;
    }
        

        function jinit_AndroidMediaPlayerOnBufferingUpdateListener_1(androidMediaPlayerWrapperListener) {
            ::MediaPlayerOnBufferingUpdateListener.jinit_MediaPlayerOnBufferingUpdateListener_0.call(this);
            this.initFields_AndroidMediaPlayerOnBufferingUpdateListener();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
            return this;
        }
        

        function onBufferingUpdate_2(mediaPlayer, i) {
            local logUtil = ::LogUtil.getInstance_0();
            logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Update buffer: ").appendint_1(i).append_1("%"), "toString_0"), this, this.ON_BUFFERING_UPDATE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1(::PlayerListener.staticGet_DEVICE_UNAVAILABLE());
        }
}

::AndroidMediaPlayerOnPreparedListener <- class(::MediaPlayerOnPreparedListener) {
    static jclassname = "AndroidMediaPlayerOnPreparedListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    ON_PREPARE = null;
    androidMediaPlayerWrapperListener = null;

    function initFields_AndroidMediaPlayerOnPreparedListener() {
            this.ON_PREPARE = "onPrepare()";
            ;
    }
        

        function jinit_AndroidMediaPlayerOnPreparedListener_1(androidMediaPlayerWrapperListener) {
            ::MediaPlayerOnPreparedListener.jinit_MediaPlayerOnPreparedListener_0.call(this);
            this.initFields_AndroidMediaPlayerOnPreparedListener();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
            return this;
        }
        

        function onPrepared_1(mp) {
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.putF_3(commonStrings.START, this, this.ON_PREPARE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1(::PlayerListener.staticGet_DEVICE_AVAILABLE());
        }
}

::AndroidMediaPlayerOnErrorListener <- class(::MediaPlayerOnErrorListener) {
    static jclassname = "AndroidMediaPlayerOnErrorListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    ON_ERROR = null;
    androidMediaPlayerWrapperListener = null;

    function initFields_AndroidMediaPlayerOnErrorListener() {
            this.ON_ERROR = "onError()";
            ;
    }
        

        function jinit_AndroidMediaPlayerOnErrorListener_1(androidMediaPlayerWrapperListener) {
            ::MediaPlayerOnErrorListener.jinit_MediaPlayerOnErrorListener_0.call(this);
            this.initFields_AndroidMediaPlayerOnErrorListener();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
            return this;
        }
        

        function onError_3(mp, what, extra) {
            local logUtil = ::LogUtil.getInstance_0();
            logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).append_1("What: ").appendint_1(what).append_1(" Extra: ").appendint_1(extra), "toString_0"), this, this.ON_ERROR);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1(::PlayerListener.staticGet_ERROR());
            return true;
        }
}

::AndroidMediaPlayerOnCompletionListener <- class(::MediaPlayerOnCompletionListener) {
    static jclassname = "AndroidMediaPlayerOnCompletionListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    ON_COMPLETE = null;
    androidMediaPlayerWrapperListener = null;

    function initFields_AndroidMediaPlayerOnCompletionListener() {
            this.ON_COMPLETE = "onComplete()";
            ;
    }
        

        function jinit_AndroidMediaPlayerOnCompletionListener_1(androidMediaPlayerWrapperListener) {
            ::MediaPlayerOnCompletionListener.jinit_MediaPlayerOnCompletionListener_0.call(this);
            this.initFields_AndroidMediaPlayerOnCompletionListener();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
            return this;
        }
        

        function onCompletion_1(mp) {
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.putF_3(commonStrings.START, this, this.ON_COMPLETE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1(::PlayerListener.staticGet_END_OF_MEDIA());
        }
}


