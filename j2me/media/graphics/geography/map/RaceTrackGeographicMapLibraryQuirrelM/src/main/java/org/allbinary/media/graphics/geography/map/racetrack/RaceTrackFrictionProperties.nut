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

::RaceTrackFrictionProperties <- class(::JObject) {
    static jclassname = "RaceTrackFrictionProperties";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    ROAD_FRICTION_NOMINATOR = 0;
    GROUND_FRICTION_NOMINATOR = 0;

    function initFields_RaceTrackFrictionProperties() {
        ;
        ;
    }
    

    function jinit_RaceTrackFrictionProperties_2(roadFriction, groundFriction) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RaceTrackFrictionProperties();
        this.ROAD_FRICTION_NOMINATOR = ::jint(::FrictionData.getFrictionDenominator_0() - roadFriction);
        this.GROUND_FRICTION_NOMINATOR = ::jint(::FrictionData.getFrictionDenominator_0() - groundFriction);
        return this;
    }
    

    function getRoadFrictionNominator_0() {
        return this.ROAD_FRICTION_NOMINATOR;
    }
    

    function getGroundFrictionNominator_0() {
        return this.GROUND_FRICTION_NOMINATOR;
    }
}


