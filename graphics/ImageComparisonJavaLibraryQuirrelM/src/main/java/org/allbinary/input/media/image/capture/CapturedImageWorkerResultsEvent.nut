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
// package org.allbinary.input.media.image.capture

::CapturedImageWorkerResultsEvent <- class(::AllBinaryEventObject) {
    static jclassname = "CapturedImageWorkerResultsEvent";
    static jpackage = "org.allbinary.input.media.image.capture";
    static jinterfaces = " ";
    frame = null;
    bufferedImage = null;

    function initFields_CapturedImageWorkerResultsEvent() {
        ;
        this.bufferedImage = null;
    }
    

    function jinit_CapturedImageWorkerResultsEvent_3(anyType, frame, bufferedImage) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_CapturedImageWorkerResultsEvent();
        this.frame = frame;
        this.setBufferedImage_1(bufferedImage);
        return this;
    }
    

    function getBufferedImage_0() {
        return this.bufferedImage;
    }
    

    function setBufferedImage_1(bufferedImage) {
        this.bufferedImage = bufferedImage;
    }
    

    function getFrame_0() {
        return this.frame;
    }
}


