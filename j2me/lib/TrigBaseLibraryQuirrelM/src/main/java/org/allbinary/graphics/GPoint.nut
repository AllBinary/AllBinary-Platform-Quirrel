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

::GPoint <- class(::JObject) {
    static jclassname = "GPoint";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    x = 0;
    y = 0;
    z = 0;

    function initFields_GPoint() {
        ;
        ;
        ;
    }
    function staticGet_POINT_LABEL() {
        if (!("GPoint.POINT_LABEL" in ::jstatic)) {
            ::jstatic["GPoint.POINT_LABEL"] <- null;
            ::jstatic["GPoint.POINT_LABEL"] <- "Point: ";
        }
        return ::jstatic["GPoint.POINT_LABEL"];
    }
    function staticSet_POINT_LABEL(value) {
        ::jstatic["GPoint.POINT_LABEL"] <- value;
        return value;
    };
    

    function getInstance_1(point) {
        return ::GPoint().jinit_GPoint_3(point.getX_0(), point.getY_0(), point.getZ_0());
    }
    

    function jinit_GPoint_3(x, y, z) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GPoint();
        this.x = x;
        this.y = y;
        this.z = z;
        return this;
    }
    

    function getX_0() {
        return this.x;
    }
    

    function getY_0() {
        return this.y;
    }
    

    function getZ_0() {
        return this.z;
    }
    

    function getRawX_0() {
        return this.x;
    }
    

    function getRawY_0() {
        return this.y;
    }
    

    function getRawZ_0() {
        return this.z;
    }
    

    function toString_0() {
        return ::GPoint.toStringStatic_3(this.getX_0(), this.getY_0(), this.getZ_0());
    }
    

    function toStringStatic_3(x, y, z) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local positionStrings = ::PositionStrings.getInstance_0();
        stringBuffer.append_1(::GPoint.staticGet_POINT_LABEL());
        stringBuffer.append_1(positionStrings.X_LABEL);
        stringBuffer.appendint_1(x);
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(positionStrings.Y_LABEL);
        stringBuffer.appendint_1(y);
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(positionStrings.Z_LABEL);
        stringBuffer.appendint_1(z);
        return ::jcall(stringBuffer, "toString_0");
    }
}


