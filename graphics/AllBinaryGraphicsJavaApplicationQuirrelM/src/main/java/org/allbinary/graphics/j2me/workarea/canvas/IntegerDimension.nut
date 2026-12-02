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
// package org.allbinary.graphics.j2me.workarea.canvas

::IntegerDimension <- class(::JObject) {
    static jclassname = "IntegerDimension";
    static jpackage = "org.allbinary.graphics.j2me.workarea.canvas";
    static jinterfaces = " ";
    width = 0;
    height = 0;

    function initFields_IntegerDimension() {
        this.width = 0;
        this.height = 0;
    }
    

    function jinit_IntegerDimension_2(width, height) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_IntegerDimension();
        this.setWidth_1(width);
        this.setHeight_1(height);
        return this;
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
}


