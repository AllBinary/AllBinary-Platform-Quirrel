// Generated Code Do Not Modify
// package org.allbinary.media.audio.music

::MusicManager <- class(::JObject) {
    static jclassname = "MusicManager";
    static jpackage = "org.allbinary.media.audio.music";
    static jinterfaces = " ";
    commonStrings = null;
    commonSeps = null;
    basicArrayListUtil = null;
    gameTickTimeDelayHelper = null;
    playerStateUtil = null;
    timeDelayHelper = null;
    playerListener = null;
    PLAY = null;
    SONG = null;
    NEXT_SONG = null;
    STOPPING = null;
    ENDING = null;
    WAITING_FOR_MEDIA_TO_END = null;
    ALREADY_PLAYING = null;
    ALREADY_ENDED = null;
    songList = null;
    currentSongSound = null;
    nextSongSound = null;
    reset = false;
    noDuration = false;
    stopped = false;

    function initFields_MusicManager() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.playerStateUtil = ::PlayerStateUtil.getInstance_0();
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        this.playerListener = ::MusicManager_MusicManagerPlayerListener().jinit_MusicManager_MusicManagerPlayerListener_2(this, this);
        this.PLAY = "Play ";
        this.SONG = " for: ";
        this.NEXT_SONG = (::CommonLabels.getInstance_0().NEXT + " Song: ");
        this.STOPPING = "Stopping Current Song: ";
        this.ENDING = "Ending Current Song: ";
        this.WAITING_FOR_MEDIA_TO_END = "Waiting for media to end";
        this.ALREADY_PLAYING = "Already Playing: ";
        this.ALREADY_ENDED = "Last Song already ended: ";
        ;
        this.currentSongSound = ::NoSound.getInstance_0();
        this.nextSongSound = ::NoSound.getInstance_0();
        ;
        ;
        this.stopped = true;
    }
    

    function jinit_MusicManager_2(musicServiceClass, songList) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MusicManager();
        this.songList = songList;
        return this;
    }
    

    function startNewSong_0() {
        if ((this.nextSongSound == ::NoSound.getInstance_0())) {
            local randomSongSound = this.basicArrayListUtil.getRandom_1(this.songList);
            this.nextSong_3(randomSongSound, 0, 0);
        }
        this.process_0();
    }
    

    function nextSong_3(nextSongSound, leftVolume, rightVolume) {
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.NEXT_SONG).append_1(::jcall(nextSongSound, "getResource_0")), "toString_0"), this, this.commonStrings.PROCESS);
        this.nextSongSound = nextSongSound;
        this.reset_0();
        this.stopped = false;
    }
    

    function reset_0() {
        this.reset = true;
    }
    

    function process_0() {
        try {
            if (this.stopped) {
                return;
            }
            if ((this.songList.size_0() == 0)) {
                return;
            }
            if ((((this.timeDelayHelper.isTime_1(this.gameTickTimeDelayHelper.startTime) && !this.noDuration)) || this.reset)) {
                this.reset = false;
                this.noDuration = false;
                local endingCurrentSongSound = this.currentSongSound;
                local nextSongSound = this.nextSongSound;
                this.nextSongSound = ::NoSound.getInstance_0();
                if ((nextSongSound == ::NoSound.getInstance_0())) {
                    this.currentSongSound = ::BasicArrayListUtil.getInstance_0().getRandom_1(this.songList);
                } else {
                    this.currentSongSound = nextSongSound;
                }
                local startingCurrentSongSound = this.currentSongSound;
                local duration = this.currentSongSound.getDuration_0();
                this.timeDelayHelper.delay = ::jint(duration);
                if ((duration <= 0)) {
                    local NO_DURATION_FOR = "No Duration for: ";
                    ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(NO_DURATION_FOR).append_1(::jcall(this.currentSongSound, "getResource_0")), "toString_0"), this, this.commonStrings.PROCESS);
                    this.currentSongSound.getPlayerP_0().addPlayerListener_1(this.playerListener);
                    this.noDuration = true;
                }
                if ((endingCurrentSongSound != ::NoSound.getInstance_0())) {
                    if (((endingCurrentSongSound == startingCurrentSongSound) && (endingCurrentSongSound.getPlayerP_0().getState_0() == ::Player.staticGet_STARTED()))) {
                        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.ALREADY_PLAYING).append_1(::jcall(endingCurrentSongSound, "getResource_0")), "toString_0"), this, this.commonStrings.PROCESS);
                        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.STOPPING).append_1(::jcall(endingCurrentSongSound, "getResource_0")).append_1(this.SONG).appendlong_1(duration), "toString_0"), this, this.commonStrings.PROCESS);
                        endingCurrentSongSound.getPlayerP_0().stop_0();
                        this.waitForStateChange_2(endingCurrentSongSound, startingCurrentSongSound);
                    } else {
                        if ((endingCurrentSongSound.getPlayerP_0().getState_0() == ::Player.staticGet_STARTED())) {
                            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.STOPPING).append_1(::jcall(endingCurrentSongSound, "getResource_0")).append_1(this.SONG).appendlong_1(duration), "toString_0"), this, this.commonStrings.PROCESS);
                            endingCurrentSongSound.getPlayerP_0().stop_0();
                            this.waitForStateChange_2(endingCurrentSongSound, startingCurrentSongSound);
                        } else {
                            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.ALREADY_ENDED).append_1(this.PLAY).append_1(::jcall(startingCurrentSongSound, "getResource_0")), "toString_0"), this, this.commonStrings.PROCESS);
                            if (::AvianUtil.isAvian_0()) {
                                endingCurrentSongSound.getPlayerP_0().stop_0();
                                startingCurrentSongSound.getPlayerP_0().stop_0();
                            }
                            startingCurrentSongSound.getPlayerP_0().start_0();
                        }
                    }
                } else {
                    ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.PLAY).append_1(::jcall(this.currentSongSound, "getResource_0")).append_1(this.SONG).appendlong_1(duration), "toString_0"), this, this.commonStrings.PROCESS);
                    this.currentSongSound.getPlayerP_0().start_0();
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local resource = ::StringUtil.getInstance_0().EMPTY_STRING;
            if ((this.currentSongSound != ::NoSound.getInstance_0())) {
                resource = ::jcall(this.currentSongSound, "getResource_0");
            }
            ::PreLogUtil.putOE_4((this.commonStrings.EXCEPTION_LABEL + resource), this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function waitForStateChange_2(endingCurrentSongSound, startingCurrentSongSound) {
        while ((endingCurrentSongSound.getPlayerP_0().getState_0() == ::Player.staticGet_STARTED())) {
            ::PreLogUtil.put_3(this.WAITING_FOR_MEDIA_TO_END, this, this.commonStrings.PROCESS);
            ::Thread.sleep_1(100);
        }
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.playerStateUtil.convert_1(endingCurrentSongSound.getPlayerP_0().getState_0())).append_1(this.commonSeps.SPACE).append_1(this.PLAY).append_1(::jcall(startingCurrentSongSound, "getResource_0")), "toString_0"), this, this.commonStrings.PROCESS);
        startingCurrentSongSound.getPlayerP_0().start_0();
    }
    

    function stop_0() {
        try {
            local currentSongSound = this.currentSongSound;
            if ((currentSongSound != ::NoSound.getInstance_0())) {
                this.stopped = true;
                ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.ENDING).append_1(::jcall(currentSongSound, "getResource_0")), "toString_0"), this, this.commonStrings.PROCESS);
                currentSongSound.getPlayerP_0().stop_0();
            }
            this.timeDelayHelper.setStartTime_1(0);
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.END).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", currentSongSound)), "toString_0"), this, this.commonStrings.END);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local resource = ::StringUtil.getInstance_0().EMPTY_STRING;
            if ((this.currentSongSound != ::NoSound.getInstance_0())) {
                resource = ::jcall(this.currentSongSound, "getResource_0");
            }
            ::PreLogUtil.putOE_4((this.commonStrings.EXCEPTION_LABEL + resource), this, this.commonStrings.END, e);
            } else {
                throw jcaught1;
            }
        }
    }
}

//Handle Media ending for Avian
::MusicManager_MusicManagerPlayerListener <- class(::JObject) {
    static jclassname = "MusicManager_MusicManagerPlayerListener";
    static jpackage = "org.allbinary.media.audio.music";
    static jinterfaces = " PlayerListener ";
    jouter = null;
    musicManager = null;

    function initFields_MusicManager_MusicManagerPlayerListener() {
            ;
            ;
    }
        

        function jinit_MusicManager_MusicManagerPlayerListener_2(jouter, musicManager) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MusicManager_MusicManagerPlayerListener();
            this.jouter = jouter;
            this.musicManager = musicManager;
            return this;
        }
        

        function playerUpdate_3(player, event, eventData) {
            ::PreLogUtil.put_3(event, this, this.musicManager.commonStrings.PROCESS);
            if ((((event == ::PlayerListener.staticGet_END_OF_MEDIA()) || (event == ::PlayerListener.staticGet_STOPPED())) || (event == ::PlayerListener.staticGet_CLOSED()))) {
                this.musicManager.reset_0();
            }
        }
}


