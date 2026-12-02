/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

::GeologicalGeographicMapCellPosition <- class(::GeographicMapCellPosition) {
    static jclassname = "GeologicalGeographicMapCellPosition";
    static jpackage = "org.allbinary.game.layer.geological.resources";
    static jinterfaces = " ";
    geologicalResource = null;

    function initFields_GeologicalGeographicMapCellPosition() {
        ;
    }
    

    function jinit_GeologicalGeographicMapCellPosition_7(column, row, columns, rows, width, height, geologicalResource) {
        ::GeographicMapCellPosition.jinit_GeographicMapCellPosition_6.call(this, column, row, columns, rows, width, height);
        this.initFields_GeologicalGeographicMapCellPosition();
        this.geologicalResource = geologicalResource;
        return this;
    }
    

    function getGeologicalResource_0() {
        return this.geologicalResource;
    }
}


