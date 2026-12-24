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
// package org.allbinary.media.graphics.geography.map

::SimpleGeographicMapCellPositionFactory <- class(::JObject) {
    static jclassname = "SimpleGeographicMapCellPositionFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " GeographicMapCellPositionFactoryInterface ";
    static jclinitstate = [0, "SimpleGeographicMapCellPositionFactory"];

    function initFields_SimpleGeographicMapCellPositionFactory() {
    }

    function jinit_SimpleGeographicMapCellPositionFactory_0() {
        if (::SimpleGeographicMapCellPositionFactory.jclinitstate[0] != 3) ::jclinit(::SimpleGeographicMapCellPositionFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SimpleGeographicMapCellPositionFactory();
        return this;
    }
    function staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION() {
        if (::SimpleGeographicMapCellPositionFactory.jclinitstate[0] != 3) {
            ::jclinit(::SimpleGeographicMapCellPositionFactory);
            if (!("SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION" in ::jstatic)) {
                ::jstatic["SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION"] <- null;
                ::jstatic["SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION"] <- ::GeographicMapCellPosition().jinit_GeographicMapCellPosition_6(::jint(-1), ::jint(-1), ::jint(-1), ::jint(-1), ::jint(-1), ::jint(-1));
            }
        }
        return ::jstatic["SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION"];
    }
    function staticSet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(value) {
        if (::SimpleGeographicMapCellPositionFactory.jclinitstate[0] != 3) ::jclinit(::SimpleGeographicMapCellPositionFactory);
        ::jstatic["SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SimpleGeographicMapCellPositionFactory, ["NULL_GEOGRAPHIC_MAP_CELL_POSITION"]);
    }
    

    function getInstance_7(geographicMapInterface, i_column, i_row, columns, rows, width, height) {
        return ::GeographicMapCellPosition().jinit_GeographicMapCellPosition_6(i_column, i_row, columns, rows, width, height);
    }
}


