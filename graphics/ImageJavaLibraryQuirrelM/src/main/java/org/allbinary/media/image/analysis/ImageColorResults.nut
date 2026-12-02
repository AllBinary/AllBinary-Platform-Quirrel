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

::ImageColorResults <- class(::JObject) {
    static jclassname = "ImageColorResults";
    static jpackage = "org.allbinary.media.image.analysis";
    static jinterfaces = " ";
    colorRange = null;
    colorAverage = null;

    function initFields_ImageColorResults() {
        this.colorRange = null;
        this.colorAverage = null;
    }
    

    function jinit_ImageColorResults_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageColorResults();
        this.setColorRange_1(::ColorRange().jinit_ColorRange_0());
        this.getColorRange_0().setMaxRed_1(::jint(-1));
        this.getColorRange_0().setMaxGreen_1(::jint(-1));
        this.getColorRange_0().setMaxBlue_1(::jint(-1));
        this.getColorRange_0().setMinRed_1(256);
        this.getColorRange_0().setMinGreen_1(256);
        this.getColorRange_0().setMinBlue_1(256);
        this.setColorAverage_1(::ColorAverage().jinit_ColorAverage_0());
        return this;
    }
    

    function getColorRange_0() {
        return this.colorRange;
    }
    

    function setColorRange_1(colorRange) {
        this.colorRange = colorRange;
    }
    

    function getColorAverage_0() {
        return this.colorAverage;
    }
    

    function setColorAverage_1(colorAverage) {
        this.colorAverage = colorAverage;
    }
}


