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
// package org.allbinary.media.image

::ImageUnifierCell <- class(::JObject) {
    static jclassname = "ImageUnifierCell";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    width = null;
    height = null;

    function initFields_ImageUnifierCell() {
        this.width = null;
        this.height = null;
    }
    

    function jinit_ImageUnifierCell_2(width, height) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageUnifierCell();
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


