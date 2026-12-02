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

::MotionRectanglesResultsFrameCacheable <- class(::JObject) {
    static jclassname = "MotionRectanglesResultsFrameCacheable";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " CacheableInterface ";
    motionRectangles = null;
    frame = null;

    function initFields_MotionRectanglesResultsFrameCacheable() {
        this.motionRectangles = null;
        ;
    }
    

    function jinit_MotionRectanglesResultsFrameCacheable_2(motionRectangles, frame) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionRectanglesResultsFrameCacheable();
        this.frame = frame;
        this.setMotionRectangles_1(motionRectangles);
        return this;
    }
    

    function getKey_0() {
        return this.frame;
    }
    

    function getMotionRectangles_0() {
        return this.motionRectangles;
    }
    

    function setMotionRectangles_1(motionRectangles) {
        this.motionRectangles = motionRectangles;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(::jgetclass(this), "getName_0"));
        stringBuffer.append_1(" Frame: ");
        stringBuffer.append_1(::jcall(this.getKey_0(), "toString_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
}


