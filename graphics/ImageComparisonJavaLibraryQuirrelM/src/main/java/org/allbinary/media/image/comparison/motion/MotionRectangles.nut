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
// package org.allbinary.media.image.comparison.motion

::MotionRectangles <- class(::JObject) {
    static jclassname = "MotionRectangles";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " ";
    name = null;
    rectangleVector = null;
    imageComparisonResult = null;
    MAX_PIXEL_DISTANCE_THRESHOLD = 0;

    function initFields_MotionRectangles() {
        ;
        this.rectangleVector = null;
        this.imageComparisonResult = null;
        this.MAX_PIXEL_DISTANCE_THRESHOLD = 2;
    }
    

    function jinit_MotionRectangles_2(name, imageComparisonResult) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionRectangles();
        this.name = name;
        this.setImageComparisonResult_1(imageComparisonResult);
        this.setVector_1(::BasicArrayListD().jinit_BasicArrayListD_0());
        return this;
    }
    

    function getVector_0() {
        return this.rectangleVector;
    }
    

    function setVector_1(rectangleVector) {
        this.rectangleVector = rectangleVector;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getImageComparisonResult_0() {
        return this.imageComparisonResult;
    }
    

    function setImageComparisonResult_1(imageComparisonResult) {
        this.imageComparisonResult = imageComparisonResult;
    }
}


