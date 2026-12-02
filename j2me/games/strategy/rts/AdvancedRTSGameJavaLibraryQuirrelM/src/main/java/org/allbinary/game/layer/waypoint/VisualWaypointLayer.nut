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
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

::VisualWaypointLayer <- class(::WaypointLayer) {
    static jclassname = "VisualWaypointLayer";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";

    function initFields_VisualWaypointLayer() {
    }
    

    function jinit_VisualWaypointLayer_10(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        ::WaypointLayer.jinit_WaypointLayer_10.call(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y);
        this.initFields_VisualWaypointLayer();
        return this;
    }
    

    function createHudPaintable_0() {
        local rtsLayerHudPaintable = ::WaypointInfoHudPaintableSingleton.getInstance_0();
        rtsLayerHudPaintable.setBasicColorP_1(this.allBinaryGameLayerManagerP.getForegroundBasicColor_0());
        rtsLayerHudPaintable.setRtsLayer_1(this);
        return rtsLayerHudPaintable;
    }
    

    function getHudPaintable_0() {
        local rtsLayerHudPaintable = ::WaypointInfoHudPaintableSingleton.getInstance_0();
        return rtsLayerHudPaintable;
    }
}


