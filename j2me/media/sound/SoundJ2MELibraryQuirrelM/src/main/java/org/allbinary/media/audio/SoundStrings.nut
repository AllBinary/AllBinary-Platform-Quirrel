/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::SoundStrings <- class(::JObject) {
    static jclassname = "SoundStrings";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "SoundStrings"];
    STOP_ALL = null;
    CLOSE_ALL = null;
    SOUND = null;
    INIT_SOUND = null;
    STOPPING_SOUND = null;
    CLOSING_SOUND = null;

    function initFields_SoundStrings() {
        this.STOP_ALL = "stopAll";
        this.CLOSE_ALL = "closeAll";
        this.SOUND = " Sound: ";
        this.INIT_SOUND = "Initializing Sound: ";
        this.STOPPING_SOUND = "Stopping Sound: ";
        this.CLOSING_SOUND = "Closing Sound: ";
    }

    function jinit_SoundStrings_0() {
        if (::SoundStrings.jclinitstate[0] != 3) ::jclinit(::SoundStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SoundStrings();
        return this;
    }
    function staticGet_instance() {
        if (::SoundStrings.jclinitstate[0] != 3) {
            ::jclinit(::SoundStrings);
            if (!("SoundStrings.instance" in ::jstatic)) {
                ::jstatic["SoundStrings.instance"] <- null;
                ::jstatic["SoundStrings.instance"] <- ::SoundStrings().jinit_SoundStrings_0();
            }
        }
        return ::jstatic["SoundStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::SoundStrings.jclinitstate[0] != 3) ::jclinit(::SoundStrings);
        ::jstatic["SoundStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SoundStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SoundStrings.staticGet_instance();
    }
}


