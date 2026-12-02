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

::ResourceWaypointLayer <- class(::WaypointLayer) {
    static jclassname = "ResourceWaypointLayer";
    static jpackage = "org.allbinary.game.layer.geological.resources";
    static jinterfaces = " ";

    function initFields_ResourceWaypointLayer() {
    }
    

    function jinit_ResourceWaypointLayer_10(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        ::WaypointLayer.jinit_WaypointLayer_10.call(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y);
        this.initFields_ResourceWaypointLayer();
        return this;
    }
    

    function createHudPaintable_0() {
        local rtsLayerHudPaintable = ::GeologicalResourceInfoHudPaintableSingleton.getInstance_0();
        rtsLayerHudPaintable.setBasicColorP_1(this.allBinaryGameLayerManagerP.getForegroundBasicColor_0());
        rtsLayerHudPaintable.setRtsLayer_1(this);
        return rtsLayerHudPaintable;
    }
    

    function getHudPaintable_0() {
        local rtsLayerHudPaintable = ::GeologicalResourceInfoHudPaintableSingleton.getInstance_0();
        return rtsLayerHudPaintable;
    }
}


