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

::ImageUnifierProperties <- class(::JObject) {
    static jclassname = "ImageUnifierProperties";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    rows = null;
    columns = null;
    imageUnifierCell = null;

    function initFields_ImageUnifierProperties() {
        this.rows = null;
        this.columns = null;
        this.imageUnifierCell = null;
    }
    

    function jinit_ImageUnifierProperties_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageUnifierProperties();
        return this;
    }
    

    function getWidth_0() {
        return ::jint(::jcall(this.getColumns_0(), "intValue_0") * ::jcall(this.getImageUnifierCell_0().getWidth_0(), "intValue_0"));
    }
    

    function getHeight_0() {
        return ::jint(::jcall(this.getRows_0(), "intValue_0") * ::jcall(this.getImageUnifierCell_0().getHeight_0(), "intValue_0"));
    }
    

    function getRows_0() {
        return this.rows;
    }
    

    function setRows_1(rows) {
        this.rows = rows;
    }
    

    function getColumns_0() {
        return this.columns;
    }
    

    function setColumns_1(columns) {
        this.columns = columns;
    }
    

    function getImageUnifierCell_0() {
        return this.imageUnifierCell;
    }
    

    function setImageUnifierCell_1(imageUnifierCell) {
        this.imageUnifierCell = imageUnifierCell;
    }
}


