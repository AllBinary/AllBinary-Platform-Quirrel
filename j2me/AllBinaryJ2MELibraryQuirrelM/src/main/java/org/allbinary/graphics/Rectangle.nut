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

::Rectangle <- class(::JObject) {
    static jclassname = "Rectangle";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    point = null;
    width = 0;
    height = 0;

    function initFields_Rectangle() {
        ;
        ;
        ;
    }
    

    function jinit_Rectangle_3(point, width, height) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Rectangle();
        this.point = point;
        this.width = width;
        this.height = height;
        return this;
    }
    

    function getPoint_0() {
        return this.point;
    }
    

    function setPoint_1(point) {
        this.point = point;
    }
    

    function getMaxX_0() {
        return ::jint(this.point.getX_0() + this.width);
    }
    

    function getMaxY_0() {
        return ::jint(this.point.getY_0() + this.height);
    }
    

    function getWidth_0() {
        return this.width;
    }
    

    function setWidth_1(width) {
        this.width = width;
    }
    

    function getHeight_0() {
        return this.height;
    }
    

    function setHeight_1(height) {
        this.height = height;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(this.getPoint_0(), "toString_0"));
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(::CommonLabels.getInstance_0().WIDTH_LABEL);
        stringBuffer.appendint_1(this.getWidth_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(::CommonLabels.getInstance_0().HEIGHT_LABEL);
        stringBuffer.appendint_1(this.getHeight_0());
        stringBuffer.append_1(" MaxX: ");
        stringBuffer.appendint_1(this.getMaxX_0());
        stringBuffer.append_1(" MaxY: ");
        stringBuffer.appendint_1(this.getMaxY_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


