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
// package org.allbinary.graphics

::CustomGPoint <- class(::GPoint) {
    static jclassname = "CustomGPoint";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    cx = 0;
    cy = 0;
    cz = 0;

    function initFields_CustomGPoint() {
        this.cx = 0;
        this.cy = 0;
        this.cz = 0;
    }
    function staticGet_NULL_CUSTOM_POINT() {
        if (!("CustomGPoint.NULL_CUSTOM_POINT" in ::jstatic)) {
            ::jstatic["CustomGPoint.NULL_CUSTOM_POINT"] <- null;
            ::jstatic["CustomGPoint.NULL_CUSTOM_POINT"] <- ::CustomGPoint().jinit_CustomGPoint_3(0, 0, 0);
        }
        return ::jstatic["CustomGPoint.NULL_CUSTOM_POINT"];
    }
    function staticSet_NULL_CUSTOM_POINT(value) {
        ::jstatic["CustomGPoint.NULL_CUSTOM_POINT"] <- value;
        return value;
    };
    

    function getInstance_1(point) {
        return ::CustomGPoint().jinit_CustomGPoint_3(point.getX_0(), point.getY_0(), point.getZ_0());
    }
    

    function getInstance3_2(x, y) {
        return ::CustomGPoint().jinit_CustomGPoint_3(x, y, 3);
    }
    

    function jinit_CustomGPoint_3(x, y, z) {
        ::GPoint.jinit_GPoint_3.call(this, x, y, z);
        this.initFields_CustomGPoint();
        return this;
    }
    

    function setX_1(x) {
        this.cx = x;
    }
    

    function getX_0() {
        return this.cx;
    }
    

    function setY_1(y) {
        this.cy = y;
    }
    

    function getY_0() {
        return this.cy;
    }
    

    function setZ_1(z) {
        this.cz = z;
    }
    

    function getZ_0() {
        return this.cz;
    }
}


