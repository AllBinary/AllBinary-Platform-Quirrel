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

::RaceTrackInfo <- class(::JObject) {
    static jclassname = "RaceTrackInfo";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    id = null;
    name = null;
    raceTrackFrictionProperties = null;
    foregroundBasicColor = null;
    backgroundBasicColor = null;
    qualifyTime = 0;
    worstContinuePosition = 0;
    totalLaps = 0;

    function initFields_RaceTrackInfo() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_RaceTrackInfo_8(id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RaceTrackInfo();
        this.id = id;
        this.name = name;
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundBasicColor = foregroundBasicColor;
        this.qualifyTime = qualifyTime;
        this.worstContinuePosition = worstContinuePosition;
        this.totalLaps = totalLaps;
        return this;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function setId_1(id) {
        this.id = id;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getQualifyTime_0() {
        return this.qualifyTime;
    }
    

    function setQualifyTime_1(qualifyTime) {
        this.qualifyTime = qualifyTime;
    }
    

    function getWorstContinuePosition_0() {
        return this.worstContinuePosition;
    }
    

    function setWorstContinuePosition_1(worstContinuePosition) {
        this.worstContinuePosition = worstContinuePosition;
    }
    

    function getTotalLaps_0() {
        return this.totalLaps;
    }
    

    function setTotalLaps_1(totalLaps) {
        this.totalLaps = totalLaps;
    }
    

    function getForegroundBasicColor_0() {
        return this.foregroundBasicColor;
    }
    

    function setForegroundBasicColor_1(foregroundBasicColor) {
        this.foregroundBasicColor = foregroundBasicColor;
    }
    

    function getBackgroundBasicColor_0() {
        return this.backgroundBasicColor;
    }
    

    function setBackgroundBasicColor_1(backgroundBasicColor) {
        this.backgroundBasicColor = backgroundBasicColor;
    }
    

    function getRaceTrackFrictionProperties_0() {
        return this.raceTrackFrictionProperties;
    }
    

    function setRaceTrackFrictionProperties_1(raceTrackFrictionProperties) {
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
    }
}


