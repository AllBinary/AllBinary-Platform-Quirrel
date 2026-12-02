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

::GeologicalGeographicMapCellPositionFactoryInitVisitor <- class(::JObject) {
    static jclassname = "GeologicalGeographicMapCellPositionFactoryInitVisitor";
    static jpackage = "org.allbinary.game.layer.geological.resources";
    static jinterfaces = " GeographicMapCellPositionFactoryInitVisitorInterface ";

    function initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor() {
    }

    function jinit_GeologicalGeographicMapCellPositionFactoryInitVisitor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor();
        return this;
    }
    

    function visit_2(tiledLayer, cellPosition) {
        local geologicalGeographicMapCellPosition = (cellPosition);
        geologicalGeographicMapCellPosition.getGeologicalResource_0().init_0();
    }
}


