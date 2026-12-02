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
// package org.allbinary.animation.image

::ImageArrayRotationAnimationInfo <- class(::JObject) {
    static jclassname = "ImageArrayRotationAnimationInfo";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    imageArray = null;
    angleIncrement = 0;
    totalAngle = 0;
    dx = 0;
    dy = 0;

    function initFields_ImageArrayRotationAnimationInfo() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_ImageArrayRotationAnimationInfo_5(imageArray, angleIncrement, totalAngle, dx, dy) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageArrayRotationAnimationInfo();
        this.imageArray = imageArray;
        this.angleIncrement = angleIncrement;
        this.totalAngle = totalAngle;
        this.dx = dx;
        this.dy = dy;
        return this;
    }
    

    function setImageArray_1(imageArray) {
        this.imageArray = imageArray;
    }
    

    function getImageArray_0() {
        return this.imageArray;
    }
    

    function getAngleInfoP_0() {
        return ::AngleInfo.getInstance_1(::jshort(this.angleIncrement));
    }
    

    function setTotalAngle_1(totalAngle) {
        this.totalAngle = totalAngle;
    }
    

    function getTotalAngle_0() {
        return this.totalAngle;
    }
    

    function setDx_1(dx) {
        this.dx = dx;
    }
    

    function getDx_0() {
        return this.dx;
    }
    

    function setDy_1(dy) {
        this.dy = dy;
    }
    

    function getDy_0() {
        return this.dy;
    }
}


