// Generated Code Do Not Modify
// package org.allbinary.media.audio.music

::MusicManager <- class(::JObject) {
    static jclassname = "MusicManager";
    static jpackage = "org.allbinary.media.audio.music";
    static jinterfaces = " ";
    PLAY = null;
    FOR = null;
    commonStrings = null;
    musicStrings = null;
    commonStateStrings = null;
    basicArrayListUtil = null;
    resourceUtil = null;
    androidServicesUtil = null;
    gameTickTimeDelayHelper = null;
    timeDelayHelper = null;
    timeDelayHelper2 = null;
    songList = null;
    currentSongSound = null;
    nextSongSound = null;
    leftVolume = 0;
    rightVolume = 0;
    musicServiceClass = null;
    currentIntent = null;

    function initFields_MusicManager() {
        this.PLAY = "Play ";
        this.FOR = " for: ";
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.musicStrings = ::MusicStrings.getInstance_0();
        this.commonStateStrings = ::CommonStateStrings.getInstance_0();
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
        this.resourceUtil = ::ResourceUtil.getInstance_0();
        this.androidServicesUtil = ::AndroidServicesUtil.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        this.timeDelayHelper2 = ::TimeDelayHelper().jinit_TimeDelayHelper_1(1200);
        ;
        this.currentSongSound = ::NoSound.getInstance_0();
        this.nextSongSound = ::NoSound.getInstance_0();
        this.leftVolume = 100;
        this.rightVolume = 100;
        ;
        ;
    }
    

    function jinit_MusicManager_2(musicServiceClass, songList) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MusicManager();
        ::PreLogUtil.put_3((this.commonStateStrings.CONTEXT + ::jstr(this.resourceUtil.getContext_0())), this, this.commonStrings.CONSTRUCTOR);
        this.musicServiceClass = musicServiceClass;
        this.currentIntent = ::Intent().jinit_Intent_2(this.resourceUtil.getContext_0(), musicServiceClass);
        this.songList = songList;
        return this;
    }
    

    function nextSong_3(nextSongSound, leftVolume, rightVolume) {
        if ((nextSongSound == null)) {
            nextSongSound = ::NoSound.getInstance_0();
        }
        this.nextSongSound = nextSongSound;
        this.leftVolume = leftVolume;
        this.rightVolume = rightVolume;
        this.reset_0();
    }
    

    function reset_0() {
        this.timeDelayHelper.delay = 0;
    }
    

    function process_0() {
        if ((this.songList.size_0() == 0)) {
            return;
        }
        if (this.timeDelayHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
            this.startNewSong_0();
            return;
        }
        if (this.timeDelayHelper2.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
            if (this.androidServicesUtil.isServiceRunning_1(::jcall(this.musicServiceClass, "getName_0"))) {
            } else {
                this.startNewSong_0();
            }
        }
    }
    

    function show_0() {
        for (local index = this.songList.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            local sound = this.songList.get_1(index);
            local duration = sound.getDuration_0();
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.PLAY).append_1(::jcall(sound, "getResource_0")).append_1(this.FOR).appendlong_1(duration), "toString_0"), this, this.commonStrings.PROCESS);
        }
    }
    

    function startNewSong_0() {
        try {
            this.resourceUtil.getContext_0().stopService_1(this.currentIntent);
            if ((this.nextSongSound == ::NoSound.getInstance_0())) {
                this.currentSongSound = this.basicArrayListUtil.getRandom_1(this.songList);
            } else {
                this.currentSongSound = this.nextSongSound;
                this.nextSongSound = ::NoSound.getInstance_0();
            }
            local duration = this.currentSongSound.getDuration_0();
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.PLAY).append_1(::jcall(this.currentSongSound, "getResource_0")).append_1(this.FOR).appendlong_1(duration), "toString_0"), this, this.commonStrings.PROCESS);
            this.timeDelayHelper.delay = ::jint(duration);
            this.currentIntent.putExtra_2(this.musicStrings.SONG_EXTRA, ::jcall(this.resourceUtil.getResourceId_1(::jcall(this.currentSongSound, "getResource_0")), "intValue_0"));
            this.currentIntent.putExtra_2(this.musicStrings.LEFT_VOLUME, this.leftVolume);
            this.currentIntent.putExtra_2(this.musicStrings.RIGHT_VOLUME, this.rightVolume);
            this.resourceUtil.getContext_0().startService_1(this.currentIntent);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local resource = ::StringUtil.getInstance_0().EMPTY_STRING;
            if ((this.currentSongSound != null)) {
                resource = ::jcall(this.currentSongSound, "getResource_0");
            }
            ::PreLogUtil.putOE_4((this.commonStrings.EXCEPTION_LABEL + resource), this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function stop_0() {
        this.resourceUtil.getContext_0().stopService_1(this.currentIntent);
    }
    

    function pause_2(activity, musicServiceClass) {
        local commonStateStrings = ::CommonStateStrings.getInstance_0();
        local musicPauseIntent = ::Intent().jinit_Intent_2(activity, musicServiceClass);
        musicPauseIntent.putExtra_2(commonStateStrings.ON_START_COMMAND, 1);
        activity.startService_1(musicPauseIntent);
    }
    

    function resume_2(activity, musicServiceClass) {
        if (::AndroidServicesUtil.getInstance_0().isServiceRunning_1(::jcall(musicServiceClass, "getName_0"))) {
            local commonStateStrings = ::CommonStateStrings.getInstance_0();
            local musicResumeIntent = ::Intent().jinit_Intent_2(activity, musicServiceClass);
            musicResumeIntent.putExtra_2(commonStateStrings.ON_START_COMMAND, 2);
            activity.startService_1(musicResumeIntent);
        }
    }
}


