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
// package org.allbinary.media.graphics.geography.map.racetrack

::FinalPositionRaceTrackFactory <- class(::JObject) {
    static jclassname = "FinalPositionRaceTrackFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    static jclinitstate = [0, "FinalPositionRaceTrackFactory"];

    function initFields_FinalPositionRaceTrackFactory() {
    }
    function staticGet_FIRST_POSITION() {
        if (!("FinalPositionRaceTrackFactory.FIRST_POSITION" in ::jstatic)) ::jstatic["FinalPositionRaceTrackFactory.FIRST_POSITION"] <- 1;
        return ::jstatic["FinalPositionRaceTrackFactory.FIRST_POSITION"];
    }
    function staticSet_FIRST_POSITION(value) {
        if (::FinalPositionRaceTrackFactory.jclinitstate[0] != 3) ::jclinit(::FinalPositionRaceTrackFactory);
        ::jstatic["FinalPositionRaceTrackFactory.FIRST_POSITION"] <- value;
        return value;
    };
    function staticGet_index() {
        if (::FinalPositionRaceTrackFactory.jclinitstate[0] != 3) {
            ::jclinit(::FinalPositionRaceTrackFactory);
            if (!("FinalPositionRaceTrackFactory.index" in ::jstatic)) {
                ::jstatic["FinalPositionRaceTrackFactory.index"] <- 0;
                ::jstatic["FinalPositionRaceTrackFactory.index"] <- ::FinalPositionRaceTrackFactory.staticGet_FIRST_POSITION();
            }
        }
        return ::jstatic["FinalPositionRaceTrackFactory.index"];
    }
    function staticSet_index(value) {
        if (::FinalPositionRaceTrackFactory.jclinitstate[0] != 3) ::jclinit(::FinalPositionRaceTrackFactory);
        ::jstatic["FinalPositionRaceTrackFactory.index"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FinalPositionRaceTrackFactory, ["FIRST_POSITION", "index"]);
    }
    

    function jinit_FinalPositionRaceTrackFactory_0() {
        if (::FinalPositionRaceTrackFactory.jclinitstate[0] != 3) ::jclinit(::FinalPositionRaceTrackFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FinalPositionRaceTrackFactory();
        return this;
    }
    

    function getInstance_0() {
        if (::FinalPositionRaceTrackFactory.jclinitstate[0] != 3) ::jclinit(::FinalPositionRaceTrackFactory);
        return ::jint(::FinalPositionRaceTrackFactory.staticSet_index(::jint(::FinalPositionRaceTrackFactory.staticGet_index() + 1)) - 1);
    }
    

    function reset_0() {
        if (::FinalPositionRaceTrackFactory.jclinitstate[0] != 3) ::jclinit(::FinalPositionRaceTrackFactory);
        ::FinalPositionRaceTrackFactory.staticSet_index(::FinalPositionRaceTrackFactory.staticGet_FIRST_POSITION());
    }
}


