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
// package org.allbinary.input.automation.module

::MotionRectangleConstraints <- class(::JObject) {
    static jclassname = "MotionRectangleConstraints";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " MotionRectangleConstraintsInterface ";
    minDimension = null;
    maxDimension = null;
    maxMotionRectangles = 0;
    minArea = 0;

    function initFields_MotionRectangleConstraints() {
        this.minDimension = null;
        this.maxDimension = null;
        this.maxMotionRectangles = 0;
        this.minArea = 0;
    }
    

    function jinit_MotionRectangleConstraints_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionRectangleConstraints();
        return this;
    }
    

    function getMinDimension_0() {
        return this.minDimension;
    }
    

    function getMaxDimension_0() {
        return this.maxDimension;
    }
    

    function isTooSmall_1(rectangle) {
        if (((rectangle.width < this.getMinDimension_0().width) || (rectangle.height < this.getMinDimension_0().height))) {
            return true;
        } else {
            return false;
        }
    }
    

    function isAreaTooSmall_1(rectangle) {
        if ((::jint(rectangle.width * rectangle.height) < this.getMinArea_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function isTooBig_1(rectangle) {
        if (((rectangle.width > this.getMaxDimension_0().width) || (rectangle.height > this.getMaxDimension_0().height))) {
            return true;
        } else {
            return false;
        }
    }
    

    function isValid_3(frame, bufferedImage, rectangle) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setMinDimension_1(minDimension) {
        this.minDimension = minDimension;
    }
    

    function setMaxDimension_1(maxDimension) {
        this.maxDimension = maxDimension;
    }
    

    function getMaxMotionRectangles_0() {
        return this.maxMotionRectangles;
    }
    

    function setMaxMotionRectangles_1(maxMotionRectangles) {
        this.maxMotionRectangles = maxMotionRectangles;
    }
    

    function getMinArea_0() {
        return this.minArea;
    }
    

    function setMinArea_1(minArea) {
        this.minArea = minArea;
    }
}


