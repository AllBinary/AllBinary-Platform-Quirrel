/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

::GeologicalGeographicMapCellPositionFactory <- class(::JObject) {
    static jclassname = "GeologicalGeographicMapCellPositionFactory";
    static jpackage = "org.allbinary.game.layer.geological.resources";
    static jinterfaces = " GeographicMapCellPositionFactoryInterface ";
    resourcePerMapCellType = null;

    function initFields_GeologicalGeographicMapCellPositionFactory() {
        ;
    }
    

    function jinit_GeologicalGeographicMapCellPositionFactory_1(resourcePerMapCellType) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeologicalGeographicMapCellPositionFactory();
        this.resourcePerMapCellType = resourcePerMapCellType;
        return this;
    }
    

    function getInstance_7(geographicMapInterface, i_column, i_row, columns, rows, width, height) {
        local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local resources = ::jint(this.resourcePerMapCellType[tiledLayer.getCell_2(i_column, i_row)] + ::MyRandomFactory.getInstance_0().getAbsoluteNextInt_1(1000));
        return ::GeologicalGeographicMapCellPosition().jinit_GeologicalGeographicMapCellPosition_7(i_column, i_row, columns, rows, width, height, ::GeologicalResource().jinit_GeologicalResource_1(resources));
    }
}


