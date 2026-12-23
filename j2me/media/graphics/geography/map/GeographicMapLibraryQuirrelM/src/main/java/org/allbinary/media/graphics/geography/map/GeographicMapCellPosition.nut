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

::GeographicMapCellPosition <- class(::CellPosition) {
    static jclassname = "GeographicMapCellPosition";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    point = null;
    midPoint = null;

    function initFields_GeographicMapCellPosition() {
        ;
        ;
    }
    

    function jinit_GeographicMapCellPosition_6(column, row, columns, rows, width, height) {
        ::CellPosition.jinit_CellPosition_4.call(this, column, row, columns, rows);
        this.initFields_GeographicMapCellPosition();
        local x = ::jint(this.getColumn_0() * width);
        local y = ::jint(this.getRow_0() * height);
        local pointFactory = ::PointFactory.getInstance_0();
        this.point = pointFactory.createXY_2(x, y);
        this.midPoint = pointFactory.createXY_2(::jint(x + ((width >> (1 & 31)))), ::jint(y + ((height >> (1 & 31)))));
        return this;
    }
    

    function getPoint_0() {
        return this.point;
    }
    

    function getMidPoint_0() {
        return this.midPoint;
    }
    

    function setMidPoint_1(midPoint) {
        this.midPoint = midPoint;
    }
}


