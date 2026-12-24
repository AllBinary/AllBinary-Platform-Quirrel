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
// package org.allbinary.audio

::AudioContentTypeDataFactory <- class(::JObject) {
    static jclassname = "AudioContentTypeDataFactory";
    static jpackage = "org.allbinary.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "AudioContentTypeDataFactory"];
    MIME_AUDIO_TONE = null;
    MIME_AUDIO_AMR = null;
    MIME_AUDIO_AMR_WB = null;
    MIME_AUDIO_WAV = null;
    MIME_AUDIO_MIDI = null;
    MIME_AUDIO_SP_MIDI = null;

    function initFields_AudioContentTypeDataFactory() {
        this.MIME_AUDIO_TONE = ::AudioContentTypeData().jinit_AudioContentTypeData_1("audio/x-tone-seq");
        this.MIME_AUDIO_AMR = ::AudioContentTypeData().jinit_AudioContentTypeData_1("audio/amr");
        this.MIME_AUDIO_AMR_WB = ::AudioContentTypeData().jinit_AudioContentTypeData_1("audio/amr-wb");
        this.MIME_AUDIO_WAV = ::AudioContentTypeData().jinit_AudioContentTypeData_1("audio/x-wav");
        this.MIME_AUDIO_MIDI = ::AudioContentTypeData().jinit_AudioContentTypeData_1("audio/midi");
        this.MIME_AUDIO_SP_MIDI = ::AudioContentTypeData().jinit_AudioContentTypeData_1("audio/sp-midi");
    }
    function staticGet_instance() {
        if (::AudioContentTypeDataFactory.jclinitstate[0] != 3) {
            ::jclinit(::AudioContentTypeDataFactory);
            if (!("AudioContentTypeDataFactory.instance" in ::jstatic)) {
                ::jstatic["AudioContentTypeDataFactory.instance"] <- null;
                ::jstatic["AudioContentTypeDataFactory.instance"] <- ::AudioContentTypeDataFactory().jinit_AudioContentTypeDataFactory_0();
            }
        }
        return ::jstatic["AudioContentTypeDataFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AudioContentTypeDataFactory.jclinitstate[0] != 3) ::jclinit(::AudioContentTypeDataFactory);
        ::jstatic["AudioContentTypeDataFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AudioContentTypeDataFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AudioContentTypeDataFactory.staticGet_instance();
    }
    

    function jinit_AudioContentTypeDataFactory_0() {
        if (::AudioContentTypeDataFactory.jclinitstate[0] != 3) ::jclinit(::AudioContentTypeDataFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AudioContentTypeDataFactory();
        return this;
    }
}


