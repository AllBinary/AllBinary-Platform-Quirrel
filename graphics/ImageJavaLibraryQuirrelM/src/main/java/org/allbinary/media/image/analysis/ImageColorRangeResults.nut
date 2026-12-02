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

::ImageColorRangeResults <- class(::JObject) {
    static jclassname = "ImageColorRangeResults";
    static jpackage = "org.allbinary.media.image.analysis";
    static jinterfaces = " ";
    colorRangeInterface = null;
    matchingPixelsChecked = 0;
    totalPixelsChecked = 0;

    function initFields_ImageColorRangeResults() {
        this.colorRangeInterface = null;
        this.matchingPixelsChecked = 0;
        this.totalPixelsChecked = 0;
    }
    

    function jinit_ImageColorRangeResults_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageColorRangeResults();
        this.setColorRangeInterface_1(::ColorRange().jinit_ColorRange_0());
        return this;
    }
    

    function getColorRangeInterface_0() {
        return this.colorRangeInterface;
    }
    

    function setColorRangeInterface_1(colorRangeInterface) {
        this.colorRangeInterface = colorRangeInterface;
    }
    

    function getMatchingPixelsChecked_0() {
        return this.matchingPixelsChecked;
    }
    

    function setMatchingPixelsChecked_1(matchingPixelsChecked) {
        this.matchingPixelsChecked = matchingPixelsChecked;
    }
    

    function addMatchingPixelsChecked_0() {
        this.matchingPixelsChecked++;
    }
    

    function getTotalPixelsChecked_0() {
        return this.totalPixelsChecked;
    }
    

    function addTotalPixelsChecked_0() {
        this.totalPixelsChecked++;
    }
    

    function setTotalPixelsChecked_1(totalPixelsChecked) {
        this.totalPixelsChecked = totalPixelsChecked;
    }
    

    function getPercent_0() {
        return (::jtofloat(::jtofloat(this.getMatchingPixelsChecked_0()) / ::jtofloat(this.getTotalPixelsChecked_0())));
    }
}


