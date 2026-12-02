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

::MotionRectangle <- class(::JObject) {
    static jclassname = "MotionRectangle";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " Cloneable ";
    rectangle = null;
    pixelDeltaVector = null;

    function initFields_MotionRectangle() {
        this.rectangle = null;
        this.pixelDeltaVector = null;
    }
    

    function jinit_MotionRectangle_1(rectangle) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionRectangle();
        this.setRectangle_1(rectangle);
        this.setPixelDeltaVector_1(::BasicArrayListD().jinit_BasicArrayListD_0());
        return this;
    }
    

    function getRectangle_0() {
        return this.rectangle;
    }
    

    function setRectangle_1(rectangle) {
        this.rectangle = rectangle;
    }
    

    function getPixelDeltaVector_0() {
        return this.pixelDeltaVector;
    }
    

    function setPixelDeltaVector_1(pixelDeltaVector) {
        this.pixelDeltaVector = pixelDeltaVector;
    }
    

    function clone_0() {
        local motionRectangle = ::MotionRectangle().jinit_MotionRectangle_1(::jcall(this.getRectangle_0(), "clone_0"));
        motionRectangle.setPixelDeltaVector_1(::jcall(this.getPixelDeltaVector_0(), "clone_0"));
        return motionRectangle;
    }
}


