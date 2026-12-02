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
// package org.allbinary.media.image.analysis

::ImageAnalysisResults <- class(::JObject) {
    static jclassname = "ImageAnalysisResults";
    static jpackage = "org.allbinary.media.image.analysis";
    static jinterfaces = " ";
    imageColorRangeResults = null;
    imageColorResults = null;
    averageAmbientLevel = 0.0;

    function initFields_ImageAnalysisResults() {
        ;
        ;
        this.averageAmbientLevel = 0.0;
    }
    

    function jinit_ImageAnalysisResults_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageAnalysisResults();
        this.imageColorRangeResults = ::ImageColorRangeResults().jinit_ImageColorRangeResults_0();
        this.imageColorResults = ::ImageColorResults().jinit_ImageColorResults_0();
        return this;
    }
    

    function getImageColorRangeResults_0() {
        return this.imageColorRangeResults;
    }
    

    function setImageColorRangeResults_1(imageColorRangeResults) {
        this.imageColorRangeResults = imageColorRangeResults;
    }
    

    function getAverageAmbientLevel_0() {
        return this.averageAmbientLevel;
    }
    

    function setAverageAmbientLevel_1(averageAmbientLevel) {
        this.averageAmbientLevel = averageAmbientLevel;
    }
    

    function getImageColorResults_0() {
        return this.imageColorResults;
    }
    

    function setImageColorResults_1(imageColorResults) {
        this.imageColorResults = imageColorResults;
    }
}


