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
// package org.allbinary.game.layer

::GeographicMapCellPositionAreaBase <- class(::JObject) {
    static jclassname = "GeographicMapCellPositionAreaBase";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " GeographicMapCellPositionAreaInterface ";

    function initFields_GeographicMapCellPositionAreaBase() {
    }

    function jinit_GeographicMapCellPositionAreaBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicMapCellPositionAreaBase();
        return this;
    }
    function staticGet_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE() {
        if (!("GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE" in ::jstatic)) {
            ::jstatic["GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE"] <- null;
            ::jstatic["GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE"] <- ::GeographicMapCellPositionAreaBase().jinit_GeographicMapCellPositionAreaBase_0();
        }
        return ::jstatic["GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE"];
    }
    function staticSet_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE(value) {
        ::jstatic["GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE"] <- value;
        return value;
    };
    

    function getNextSurroundingGeographicMapCellPosition_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getOccupyingGeographicMapCellPositionList_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getSurroundingGeographicMapCellPositionList_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function update_1(geographicMapInterface) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


