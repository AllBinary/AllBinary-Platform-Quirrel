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

::GeologicalResourceInfoHudPaintable <- class(::WaypointInfoHudPaintable) {
    static jclassname = "GeologicalResourceInfoHudPaintable";
    static jpackage = "org.allbinary.game.layer.geological.resources";
    static jinterfaces = " ";
    keyvalueDrawString_pGeologicalResourceInfoHudPaintable = null;
    fontHeight = 0;

    function initFields_GeologicalResourceInfoHudPaintable() {
        ;
        this.fontHeight = 0;
    }
    function staticGet_RESOURCES() {
        if (!("GeologicalResourceInfoHudPaintable.RESOURCES" in ::jstatic)) {
            ::jstatic["GeologicalResourceInfoHudPaintable.RESOURCES"] <- null;
            ::jstatic["GeologicalResourceInfoHudPaintable.RESOURCES"] <- "Resources: ";
        }
        return ::jstatic["GeologicalResourceInfoHudPaintable.RESOURCES"];
    }
    function staticSet_RESOURCES(value) {
        ::jstatic["GeologicalResourceInfoHudPaintable.RESOURCES"] <- value;
        return value;
    };
    

    function jinit_GeologicalResourceInfoHudPaintable_0() {
        ::WaypointInfoHudPaintable.jinit_WaypointInfoHudPaintable_0.call(this);
        this.initFields_GeologicalResourceInfoHudPaintable();
        this.keyvalueDrawString_pGeologicalResourceInfoHudPaintable = ::KeyValueDrawCharArray().jinit_KeyValueDrawCharArray_2(::GeologicalResourceInfoHudPaintable.staticGet_RESOURCES(), this.textX);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        ::WaypointInfoHudPaintable.updateMeasurement_1.call(this, graphics);
        local font = graphics.getFont_0();
        this.fontHeight = ((2 * font.getHeight_0()));
    }
    

    function updateSelectionInfo_0() {
        ::WaypointInfoHudPaintable.updateSelectionInfo_0.call(this);
        local rtsLayer = this.rtsLayerP;
        local list = rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
        local total = 0;
        for (local index = list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            local geographicMapCellPosition = list.get_1(index);
            total = ::jint(total + geographicMapCellPosition.getGeologicalResource_0().getTotal_0());
        }
        this.keyvalueDrawString_pGeologicalResourceInfoHudPaintable.update_2(this.getPrimitiveLongUtil_0().getCharArray_1(total), this.getPrimitiveLongUtil_0().getCurrentTotalDigits_0());
    }
    

    function paint_1(graphics) {
        ::WaypointInfoHudPaintable.paint_1.call(this, graphics);
        this.keyvalueDrawString_pGeologicalResourceInfoHudPaintable.paint_2(graphics, ((this.y + this.fontHeight)));
    }
}


