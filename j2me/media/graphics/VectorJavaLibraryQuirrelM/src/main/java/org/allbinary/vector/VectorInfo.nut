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
// package org.allbinary.vector

::VectorInfo <- class(::JObject) {
    static jclassname = "VectorInfo";
    static jpackage = "org.allbinary.vector";
    static jinterfaces = " ";
    width = 0;
    height = 0;
    points = null;
    totalFrames = 0;

    function initFields_VectorInfo() {
        ;
        ;
        ;
        ;
    }
    

    function jinit_VectorInfo_4(width, height, points, totalFrames) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorInfo();
        this.width = width;
        this.height = height;
        this.points = points;
        this.totalFrames = totalFrames;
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
    

    function getPoints_0() {
        return this.points;
    }
    

    function setPoints_1(points) {
        this.points = points;
    }
    

    function getTotalFrames_0() {
        return this.totalFrames;
    }
    

    function setTotalFrames_1(totalFrames) {
        this.totalFrames = totalFrames;
    }
}


