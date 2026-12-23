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

::PCClipWavPlayer <- class(::BasicPlayer) {
    static jclassname = "PCClipWavPlayer";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " LineListener ";
    logUtil = null;
    audioInputStream = null;
    clip = null;

    function initFields_PCClipWavPlayer() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_PCClipWavPlayer_1(inputStream) {
        ::BasicPlayer.jinit_BasicPlayer_0.call(this);
        this.initFields_PCClipWavPlayer();
        local audioInputStream = ::AudioInputStream().jinit_AudioInputStream_3(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(::NullUtil.getInstance_0().NULL_BYTE_ARRAY), ::NullAudioFormat.staticGet_NULL_AUDIO_FORMAT(), 0);
        local clip = ::NullClip().jinit_NullClip_0();
        try {
            audioInputStream = ::AudioSystem.getAudioInputStream_1(inputStream);
            clip = this.create_1(audioInputStream);
            if ((clip == null)) {
                this.logUtil.put_4("Clip was null", this, this.commonStrings.CONSTRUCTOR, ::Exception().jinit_Exception_0());
                throw ::RuntimeException().jinit_RuntimeException_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        this.audioInputStream = audioInputStream;
        this.clip = clip;
        return this;
    }
    

    function close_0() {
        ::MusicThreadPool.getInstance_0().runTask_1(::PCClipWavPlayer_PCClipWavPlayer_Anon_close_1().jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1(this));
    }
    

    function close2_0() {
        this.clip.drain_0();
        this.clip.flush_0();
        this.clip.close_0();
    }
    

    function getContentType_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function start_0() {
        ::MusicThreadPool.getInstance_0().runTask_1(::PCClipWavPlayer_PCClipWavPlayer_Anon_start_1().jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1(this));
    }
    

    function start2_0() {
        this.clip.setFramePosition_1(0);
        this.clip.loop_1(this.getLoopCount_0());
        this.clip.start_0();
        ::BasicPlayer.start_0.call(this);
    }
    

    function create_1(audioInputStream) {
        local clip = ::AudioSystem.getClip_0();
        clip.addLineListener_1(this);
        clip.open_1(audioInputStream);
        return clip;
    }
    

    function stop_0() {
        ::MusicThreadPool.getInstance_0().runTask_1(::PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1().jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1(this));
    }
    

    function stop2_0() {
        this.clip.stop_0();
        ::BasicPlayer.stop_0.call(this);
    }
    

    function getControl_1(controlType) {
        return ::NullControl().jinit_NullControl_0();
    }
    

    function getControls_0() {
        return ::jnewarray(0, null);
    }
    

    function setVolume_2(leftVolume, rightVolume) {
        this.setVolumeF_1(::jtofloat(::jfdiv((::jtofloat(leftVolume)), ::jtofloat(100.0))));
    }
    

    function getVolume_0() {
        local masterGainFloatControl = this.clip.getControl_1(::FloatControl.staticGet_Type().MASTER_GAIN);
        return ::jtofloat(::Math.pow_2(::jtofloat(10.0), ::jfdiv(masterGainFloatControl.getValue_0(), ::jtofloat(20.0))));
    }
    

    function setVolumeF_1(volume) {
        if (((volume < ::jtofloat(0.0)) || (volume > ::jtofloat(1.0)))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Volume: " + ::jfloatstr(volume, true)));
        }
        local masterGainFloatControl = this.clip.getControl_1(::FloatControl.staticGet_Type().MASTER_GAIN);
        masterGainFloatControl.setValue_1(::jtofloat(::jtofloat(20.0) * ::jtofloat(::Math.log10_1(volume))));
    }
    

    function getDuration_0() {
        return (this.clip.getMicrosecondLength_0() / 1000);
    }
    

    function update_1(event) {
        if (::jcall(event.getType_0(), "equals_1", ::LineEvent.staticGet_Type().STOP)) {
            local size = this.listenersList.size_0();
            for (local index = 0; (index < size); index++) {
                local listener = this.listenersList.get_1(size);
                listener.playerUpdate_3(this, ::PlayerListener.staticGet_END_OF_MEDIA(), null);
            }
        }
    }
}

::PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 <- class(::ARunnable) {
    static jclassname = "PCClipWavPlayer_PCClipWavPlayer_Anon_close_1";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    jouter = null;

    function initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1() {
            ;
    }
        

        function jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1(jouter) {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1();
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            try {
                this.jouter.close2_0();
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught1;
                }
            }
        }
}

::PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 <- class(::ARunnable) {
    static jclassname = "PCClipWavPlayer_PCClipWavPlayer_Anon_start_1";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    jouter = null;

    function initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1() {
            ;
    }
        

        function jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1(jouter) {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1();
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            try {
                this.jouter.start2_0();
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught2;
                }
            }
        }
}

::PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 <- class(::ARunnable) {
    static jclassname = "PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    jouter = null;

    function initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1() {
            ;
    }
        

        function jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1(jouter) {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1();
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            try {
                this.jouter.stop2_0();
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                } else {
                    throw jcaught3;
                }
            }
        }
}


