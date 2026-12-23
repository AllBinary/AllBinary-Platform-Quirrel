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
        this.mOnBufferingUpdateListener = ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_2(this, this);
        this.mOnPreparedListener = ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_2(this, this);
        this.mOnErrorListener = ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_2(this, this);
        this.mOnCompletionListener = ::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_2(this, this);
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

::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener <- class(::JObject) {
    static jclassname = "AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " MediaPlayer_OnBufferingUpdateListener ";
    jouter = null;

    function initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener() {
            ;
    }
        

        function onBufferingUpdate_2(mediaPlayer, i) {
        }
        

        function jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener();
            this.jouter = jouter;
            return this;
        }
}

::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener <- class(::JObject) {
    static jclassname = "AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " MediaPlayer_OnPreparedListener ";
    jouter = null;

    function initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener() {
            ;
    }
        

        function onPrepared_1(mp) {
        }
        

        function jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener();
            this.jouter = jouter;
            return this;
        }
}

::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener <- class(::JObject) {
    static jclassname = "AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " MediaPlayer_OnErrorListener ";
    jouter = null;

    function initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener() {
            ;
    }
        

        function onError_3(mp, what, extra) {
            return false;
        }
        

        function jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener();
            this.jouter = jouter;
            return this;
        }
}

::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener <- class(::JObject) {
    static jclassname = "AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " MediaPlayer_OnCompletionListener ";
    jouter = null;

    function initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener() {
            ;
    }
        

        function onCompletion_1(mp) {
        }
        

        function jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener();
            this.jouter = jouter;
            return this;
        }
}

::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener <- class(::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener) {
    static jclassname = "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    jouter = null;
    ON_BUFFERING_UPDATE = null;
    androidMediaPlayerWrapperListener = null;

    function initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener() {
            ;
            this.ON_BUFFERING_UPDATE = "onBufferingUpdate()";
            ;
    }
        

        function jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_2(jouter, androidMediaPlayerWrapperListener) {
            ::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_1.call(this, jouter);
            this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener();
            this.jouter = jouter;
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
            return this;
        }
        

        function onBufferingUpdate_2(mediaPlayer, i) {
            local logUtil = ::LogUtil.getInstance_0();
            logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Update buffer: ").appendint_1(i).append_1("%"), "toString_0"), this, this.ON_BUFFERING_UPDATE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1(::PlayerListener.staticGet_DEVICE_UNAVAILABLE());
        }
}

::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener <- class(::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener) {
    static jclassname = "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    jouter = null;
    ON_PREPARE = null;
    androidMediaPlayerWrapperListener = null;

    function initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener() {
            ;
            this.ON_PREPARE = "onPrepare()";
            ;
    }
        

        function jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_2(jouter, androidMediaPlayerWrapperListener) {
            ::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_1.call(this, jouter);
            this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener();
            this.jouter = jouter;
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

::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener <- class(::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener) {
    static jclassname = "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    jouter = null;
    ON_ERROR = null;
    androidMediaPlayerWrapperListener = null;

    function initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener() {
            ;
            this.ON_ERROR = "onError()";
            ;
    }
        

        function jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_2(jouter, androidMediaPlayerWrapperListener) {
            ::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_1.call(this, jouter);
            this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener();
            this.jouter = jouter;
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

::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener <- class(::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener) {
    static jclassname = "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    jouter = null;
    ON_COMPLETE = null;
    androidMediaPlayerWrapperListener = null;

    function initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener() {
            ;
            this.ON_COMPLETE = "onComplete()";
            ;
    }
        

        function jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_2(jouter, androidMediaPlayerWrapperListener) {
            ::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_1.call(this, jouter);
            this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener();
            this.jouter = jouter;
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


