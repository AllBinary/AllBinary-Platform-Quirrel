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

::TerrainEvent <- class(::AllBinaryEventObject) {
    static jclassname = "TerrainEvent";
    static jpackage = "org.allbinary.game.terrain";
    static jinterfaces = " ";
    basicTerrainInfo = null;

    function initFields_TerrainEvent() {
        this.basicTerrainInfo = ::BasicTerrainInfo.staticGet_NULL_BASIC_TERRAIN_INFO();
    }
    

    function jinit_TerrainEvent_1(basicTerrainInfo) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, basicTerrainInfo);
        this.initFields_TerrainEvent();
        this.setBasicTerrainInfo_1(this.basicTerrainInfo);
        return this;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("TerrainEvent: \n");
        stringBuffer.append_1("LayerInterface: ");
        stringBuffer.append_1(::jcall(this.basicTerrainInfo, "toString_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getBasicTerrainInfo_0() {
        return this.basicTerrainInfo;
    }
    

    function setBasicTerrainInfo_1(basicTerrainInfo) {
        this.basicTerrainInfo = basicTerrainInfo;
    }
    

    function setBasicTerrainInfoForCircularStaticPool_1(basicTerrainInfo) {
        this.basicTerrainInfo = basicTerrainInfo;
    }
}


