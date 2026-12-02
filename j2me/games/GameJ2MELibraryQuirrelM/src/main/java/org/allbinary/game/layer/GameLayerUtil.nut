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
// package org.allbinary.game.layer

::GameLayerUtil <- class(::JObject) {
    static jclassname = "GameLayerUtil";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_GameLayerUtil() {
    }
    

    function jinit_GameLayerUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameLayerUtil();
        return this;
    }
    

    function isOnScreen_1(layer) {
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local viewPosition = layer.getViewPosition_0();
        return ::GameLayerUtil.isInside_8(viewPosition.getX_0(), viewPosition.getY_0(), viewPosition.getX2_0(), viewPosition.getY2_0(), 0, 0, displayInfo.getLastWidth_0(), displayInfo.getLastHeight_0());
    }
    

    function isInside_8(rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2) {
        if (((((rectX1 > rect2X1) && (rectX2 < rect2X2)) && (rectY1 > rect2Y1)) && (rectY2 < rect2Y2))) {
            return true;
        } else {
            return false;
        }
    }
}


