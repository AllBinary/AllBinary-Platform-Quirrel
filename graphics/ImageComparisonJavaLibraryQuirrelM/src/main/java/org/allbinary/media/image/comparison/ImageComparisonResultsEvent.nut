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
// package org.allbinary.media.image.comparison

::ImageComparisonResultsEvent <- class(::AllBinaryEventObject) {
    static jclassname = "ImageComparisonResultsEvent";
    static jpackage = "org.allbinary.media.image.comparison";
    static jinterfaces = " ";
    imageComparisonResult = null;

    function initFields_ImageComparisonResultsEvent() {
        this.imageComparisonResult = null;
    }
    

    function jinit_ImageComparisonResultsEvent_2(anyType, imageComparisonInfo) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_ImageComparisonResultsEvent();
        this.setImageComparisonResult_1(imageComparisonInfo);
        return this;
    }
    

    function getImageComparisonResult_0() {
        return this.imageComparisonResult;
    }
    

    function setImageComparisonResult_1(imageComparisonResult) {
        this.imageComparisonResult = imageComparisonResult;
    }
}


