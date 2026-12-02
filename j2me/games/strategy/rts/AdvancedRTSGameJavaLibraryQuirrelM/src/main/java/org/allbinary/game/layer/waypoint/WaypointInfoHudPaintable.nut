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
// package org.allbinary.game.layer.waypoint

::WaypointInfoHudPaintable <- class(::SelectionHudPaintable) {
    static jclassname = "WaypointInfoHudPaintable";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    keyvalueDrawString = null;
    rtsLayerP = null;
    textLine2Y = 0;

    function initFields_WaypointInfoHudPaintable() {
        ;
        this.rtsLayerP = ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER();
        this.textLine2Y = 0;
    }
    

    function jinit_WaypointInfoHudPaintable_0() {
        ::SelectionHudPaintable.jinit_SelectionHudPaintable_0.call(this);
        this.initFields_WaypointInfoHudPaintable();
        this.keyvalueDrawString = ::KeyValueDrawString().jinit_KeyValueDrawString_2("Owner: ", this.textX);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        ::SelectionHudPaintable.updateMeasurement_1.call(this, graphics);
        local font = graphics.getFont_0();
        this.textLine2Y = ((this.y + font.getHeight_0()));
    }
    

    function updateSelectionInfo_0() {
        local rtsLayer = this.rtsLayerP;
        this.setName_1(::jcall(rtsLayer, "getName_0"));
        this.setAnimationInterface_1(rtsLayer.getVerticleBuildAnimationInterface_0());
        this.keyvalueDrawString.update_1(::jcall(rtsLayer.getParentLayer_0(), "getName_0"));
    }
    

    function setRtsLayer_1(rtsLayer) {
        this.rtsLayerP = rtsLayer;
    }
    

    function getRtsLayer_0() {
        return this.rtsLayerP;
    }
    

    function paint_1(graphics) {
        ::SelectionHudPaintable.paint_1.call(this, graphics);
        this.keyvalueDrawString.paint_2(graphics, this.textLine2Y);
        this.getAnimationInterface_0().paintXY_3(graphics, this.imageX, this.y);
    }
}


