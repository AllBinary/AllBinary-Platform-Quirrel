// Generated Code Do Not Modify
// package org.allbinary.media.audio.music

::BaseMusicService <- class(::Service) {
    static jclassname = "BaseMusicService";
    static jpackage = "org.allbinary.media.audio.music";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    commonStateStrings = null;
    ALREADY_PLAYING = null;
    WAITING_FOR_MUSIC_TO_END = null;
    player = null;
    songId = 0;
    leftVolume = 0;
    rightVolume = 0;

    function initFields_BaseMusicService() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonStateStrings = ::CommonStateStrings.getInstance_0();
        this.ALREADY_PLAYING = "This is one song per music service";
        this.WAITING_FOR_MUSIC_TO_END = "Waiting for music to end";
        this.player = ::NullAndroidCanvas.staticGet_NULL_MEDIA_PLAYER();
        this.songId = ::jint(-1);
        this.leftVolume = ::jint(-1);
        this.rightVolume = ::jint(-1);
    }

    function jinit_BaseMusicService_0() {
        ::Service.jinit_Service_0.call(this);
        this.initFields_BaseMusicService();
        return this;
    }
    

    function onBind_1(intent) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStateStrings.BIND);
        return null;
    }
    

    function onCreate_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStateStrings.CREATE);
    }
    

    function onDestroy_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStateStrings.DESTROY);
        if ((this.player != ::NullAndroidCanvas.staticGet_NULL_MEDIA_PLAYER())) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStateStrings.PAUSE);
            this.player.stop_0();
            this.player.reset_0();
            this.player.release_0();
        }
    }
    

    function pause_0() {
        if ((this.player != ::NullAndroidCanvas.staticGet_NULL_MEDIA_PLAYER())) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStateStrings.PAUSE);
            this.player.pause_0();
        }
    }
    

    function resume_0() {
        if (((this.player != ::NullAndroidCanvas.staticGet_NULL_MEDIA_PLAYER()) && !this.player.isPlaying_0())) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStateStrings.RESUME);
            this.player.start_0();
        }
    }
    

    function start_0() {
        this.player = ::MediaPlayer.create_2(this, this.songId);
        this.player.setVolume_2(::jtofloat(::jfdiv((::jtofloat(this.leftVolume)), ::jtofloat(100.0))), ::jtofloat(::jfdiv((::jtofloat(this.rightVolume)), ::jtofloat(100.0))));
        this.player.setLooping_1(false);
        this.player.start_0();
    }
    

    function onStart_2(intent, startid) {
        this.onStartCommandIntent_1(intent);
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStateStrings.START);
    }
    

    function onStartCommand_3(intent, flags, startId) {
        this.onStartCommandIntent_1(intent);
        return ::Service.staticGet_START_STICKY();
    }
    

    function onStartCommandIntent_1(intent) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStateStrings.ON_START_COMMAND);
        local musicStrings = ::MusicStrings.getInstance_0();
        if ((intent != null)) {
            local command = intent.getIntExtra_2(this.commonStateStrings.ON_START_COMMAND, ::jint(-1));
            this.logUtil.putF_3((::CommonLabels.getInstance_0().COMMAND_LABEL + ::jstr(command)), this, this.commonStateStrings.ON_START_COMMAND);
            if ((command == 1)) {
                this.pause_0();
                return;
            } else if ((command == 2)) {
                this.resume_0();
                return;
            } else {
                this.songId = intent.getIntExtra_2(musicStrings.SONG_EXTRA, ::jint(-1));
                this.leftVolume = intent.getIntExtra_2(musicStrings.LEFT_VOLUME, ::jint(-1));
                this.rightVolume = intent.getIntExtra_2(musicStrings.RIGHT_VOLUME, ::jint(-1));
            }
        } else {
            throw ::RuntimeException().jinit_RuntimeException_1("Started service without intent");
        }
        if ((this.songId != ::jint(-1))) {
            ::System.gc_0();
            if (((this.player != ::NullAndroidCanvas.staticGet_NULL_MEDIA_PLAYER()) && this.player.isPlaying_0())) {
                local player = this.player;
                this.logUtil.putF_3(this.ALREADY_PLAYING, this, this.commonStateStrings.ON_START_COMMAND);
                local runnable = ::BaseMusicService_MusicRunnable().jinit_BaseMusicService_MusicRunnable_3(this, player, intent);
                local thread = ::Thread().jinit_Thread_1(runnable);
                thread.start_0();
                return;
            }
            this.start_0();
        }
    }
}

//A member class instead of a local class using the method's player and intent since most of the converted languages do not have local classes.
::BaseMusicService_MusicRunnable <- class(::ARunnable) {
    static jclassname = "BaseMusicService_MusicRunnable";
    static jpackage = "org.allbinary.media.audio.music";
    static jinterfaces = " ";
    baseMusicService = null;
    player = null;
    intent = null;

    function initFields_BaseMusicService_MusicRunnable() {
            ;
            ;
            ;
    }
        

        function jinit_BaseMusicService_MusicRunnable_3(baseMusicService, player, intent) {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_BaseMusicService_MusicRunnable();
            this.baseMusicService = baseMusicService;
            this.player = player;
            this.intent = intent;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            local commonStateStrings = ::CommonStateStrings.getInstance_0();
            try {
                while (this.player.isPlaying_0()) {
                    logUtil.putF_3(this.baseMusicService.WAITING_FOR_MUSIC_TO_END, this, commonStateStrings.ON_START_COMMAND);
                    ::Thread.sleep_1(1200);
                }
                this.baseMusicService.onStartCommandIntent_1(this.intent);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                logUtil.put_4(commonStrings.EXCEPTION, this, commonStateStrings.ON_START_COMMAND, e);
                } else {
                    throw jcaught0;
                }
            }
        }
}


