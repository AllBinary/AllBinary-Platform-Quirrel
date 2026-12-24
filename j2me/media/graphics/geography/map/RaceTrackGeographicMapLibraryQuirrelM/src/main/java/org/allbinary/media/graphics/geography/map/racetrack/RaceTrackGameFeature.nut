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

::RaceTrackGameFeature <- class(::GameFeature) {
    static jclassname = "RaceTrackGameFeature";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    static jclinitstate = [0, "RaceTrackGameFeature"];

    function initFields_RaceTrackGameFeature() {
    }
    function staticGet_MINI_MAP() {
        if (::RaceTrackGameFeature.jclinitstate[0] != 3) {
            ::jclinit(::RaceTrackGameFeature);
            if (!("RaceTrackGameFeature.MINI_MAP" in ::jstatic)) {
                ::jstatic["RaceTrackGameFeature.MINI_MAP"] <- null;
                ::jstatic["RaceTrackGameFeature.MINI_MAP"] <- ::RaceTrackGameFeature().jinit_RaceTrackGameFeature_1("Mini Map");
            }
        }
        return ::jstatic["RaceTrackGameFeature.MINI_MAP"];
    }
    function staticSet_MINI_MAP(value) {
        if (::RaceTrackGameFeature.jclinitstate[0] != 3) ::jclinit(::RaceTrackGameFeature);
        ::jstatic["RaceTrackGameFeature.MINI_MAP"] <- value;
        return value;
    };
    function staticGet_AUTO_FINISH_AI() {
        if (::RaceTrackGameFeature.jclinitstate[0] != 3) {
            ::jclinit(::RaceTrackGameFeature);
            if (!("RaceTrackGameFeature.AUTO_FINISH_AI" in ::jstatic)) {
                ::jstatic["RaceTrackGameFeature.AUTO_FINISH_AI"] <- null;
                ::jstatic["RaceTrackGameFeature.AUTO_FINISH_AI"] <- ::RaceTrackGameFeature().jinit_RaceTrackGameFeature_1("Auto Finish AI");
            }
        }
        return ::jstatic["RaceTrackGameFeature.AUTO_FINISH_AI"];
    }
    function staticSet_AUTO_FINISH_AI(value) {
        if (::RaceTrackGameFeature.jclinitstate[0] != 3) ::jclinit(::RaceTrackGameFeature);
        ::jstatic["RaceTrackGameFeature.AUTO_FINISH_AI"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RaceTrackGameFeature, ["MINI_MAP", "AUTO_FINISH_AI"]);
    }
    

    function jinit_RaceTrackGameFeature_1(name) {
        if (::RaceTrackGameFeature.jclinitstate[0] != 3) ::jclinit(::RaceTrackGameFeature);
        ::GameFeature.jinit_GameFeature_1.call(this, name);
        this.initFields_RaceTrackGameFeature();
        return this;
    }
}


