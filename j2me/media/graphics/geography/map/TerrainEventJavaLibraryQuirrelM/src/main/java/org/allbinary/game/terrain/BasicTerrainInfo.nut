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
// package org.allbinary.game.terrain

::BasicTerrainInfo <- class(::JObject) {
    static jclassname = "BasicTerrainInfo";
    static jpackage = "org.allbinary.game.terrain";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicTerrainInfo"];
    angle = null;

    function initFields_BasicTerrainInfo() {
        ;
    }
    function staticGet_NULL_BASIC_TERRAIN_INFO() {
        if (::BasicTerrainInfo.jclinitstate[0] != 3) {
            ::jclinit(::BasicTerrainInfo);
            if (!("BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO" in ::jstatic)) {
                ::jstatic["BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO"] <- null;
                ::jstatic["BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO"] <- ::BasicTerrainInfo().jinit_BasicTerrainInfo_1(::AngleFactory.getInstance_0().NOT_ANGLE);
            }
        }
        return ::jstatic["BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO"];
    }
    function staticSet_NULL_BASIC_TERRAIN_INFO(value) {
        if (::BasicTerrainInfo.jclinitstate[0] != 3) ::jclinit(::BasicTerrainInfo);
        ::jstatic["BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicTerrainInfo, ["NULL_BASIC_TERRAIN_INFO"]);
    }
    

    function jinit_BasicTerrainInfo_1(angle) {
        if (::BasicTerrainInfo.jclinitstate[0] != 3) ::jclinit(::BasicTerrainInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicTerrainInfo();
        this.angle = angle;
        return this;
    }
    

    function getAngle_0() {
        return this.angle;
    }
    

    function setAngle_1(angle) {
        this.angle = angle;
    }
}


