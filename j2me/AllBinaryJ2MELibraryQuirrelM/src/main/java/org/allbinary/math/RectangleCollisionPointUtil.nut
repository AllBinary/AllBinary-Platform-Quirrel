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
// package org.allbinary.math

::RectangleCollisionPointUtil <- class(::JObject) {
    static jclassname = "RectangleCollisionPointUtil";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";

    function initFields_RectangleCollisionPointUtil() {
    }
    

    function jinit_RectangleCollisionPointUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RectangleCollisionPointUtil();
        return this;
    }
    

    function allPointsInside_5(rectX1, rectY1, rectX2, rectY2, list) {
        local rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        local point = null;
        for (local index = list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            point = list.objectArray[index];
            if (!rectangleCollisionUtil.isInside_6(rectX1, rectY1, rectX2, rectY2, point.getX_0(), point.getY_0())) {
                return false;
            }
        }
        return true;
    }
    

    function allPointsInsideCell_7(rectX1, rectY1, rectX2, rectY2, list, xCellSize, yCellSize) {
        local rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        local point = null;
        for (local index = list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            point = list.objectArray[index];
            if (!rectangleCollisionUtil.isInside_6(rectX1, rectY1, rectX2, rectY2, ::jint(point.getX_0() * xCellSize), ::jint(point.getY_0() * yCellSize))) {
                return false;
            }
        }
        return true;
    }
}


