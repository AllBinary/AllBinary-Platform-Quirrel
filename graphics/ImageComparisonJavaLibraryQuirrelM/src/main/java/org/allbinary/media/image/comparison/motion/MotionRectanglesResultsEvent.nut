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

::MotionRectanglesResultsEvent <- class(::AllBinaryEventObject) {
    static jclassname = "MotionRectanglesResultsEvent";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " ";
    frame = null;
    motionRectangles = null;

    function initFields_MotionRectanglesResultsEvent() {
        ;
        this.motionRectangles = null;
    }
    

    function jinit_MotionRectanglesResultsEvent_3(anyType, frame, motionRectangles) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_MotionRectanglesResultsEvent();
        this.frame = frame;
        this.setMotionRectangles_1(motionRectangles);
        return this;
    }
    

    function getMotionRectangles_0() {
        return this.motionRectangles;
    }
    

    function setMotionRectangles_1(motionRectangles) {
        this.motionRectangles = motionRectangles;
    }
    

    function getFrame_0() {
        return this.frame;
    }
}


