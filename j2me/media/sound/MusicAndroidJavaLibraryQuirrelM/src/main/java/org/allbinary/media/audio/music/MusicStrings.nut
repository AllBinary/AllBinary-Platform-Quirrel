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
// package org.allbinary.media.audio.music

::MusicStrings <- class(::JObject) {
    static jclassname = "MusicStrings";
    static jpackage = "org.allbinary.media.audio.music";
    static jinterfaces = " ";
    static jclinitstate = [0, "MusicStrings"];
    SONG_EXTRA = null;
    LEFT_VOLUME = null;
    RIGHT_VOLUME = null;

    function initFields_MusicStrings() {
        this.SONG_EXTRA = "SONG";
        this.LEFT_VOLUME = "LEFT_VOLUME";
        this.RIGHT_VOLUME = "RIGHT_VOLUME";
    }

    function jinit_MusicStrings_0() {
        if (::MusicStrings.jclinitstate[0] != 3) ::jclinit(::MusicStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MusicStrings();
        return this;
    }
    function staticGet_instance() {
        if (::MusicStrings.jclinitstate[0] != 3) {
            ::jclinit(::MusicStrings);
            if (!("MusicStrings.instance" in ::jstatic)) {
                ::jstatic["MusicStrings.instance"] <- null;
                ::jstatic["MusicStrings.instance"] <- ::MusicStrings().jinit_MusicStrings_0();
            }
        }
        return ::jstatic["MusicStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::MusicStrings.jclinitstate[0] != 3) ::jclinit(::MusicStrings);
        ::jstatic["MusicStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MusicStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MusicStrings.staticGet_instance();
    }
}


