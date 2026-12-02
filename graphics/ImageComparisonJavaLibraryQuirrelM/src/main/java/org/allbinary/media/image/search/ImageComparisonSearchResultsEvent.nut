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
// package org.allbinary.media.image.search

::ImageComparisonSearchResultsEvent <- class(::AllBinaryEventObject) {
    static jclassname = "ImageComparisonSearchResultsEvent";
    static jpackage = "org.allbinary.media.image.search";
    static jinterfaces = " ";
    imageComparisonSearch = null;

    function initFields_ImageComparisonSearchResultsEvent() {
        this.imageComparisonSearch = null;
    }
    

    function jinit_ImageComparisonSearchResultsEvent_2(anyType, imageComparisonSearch) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_ImageComparisonSearchResultsEvent();
        this.setImageComparisonSearch_1(imageComparisonSearch);
        return this;
    }
    

    function getImageComparisonSearch_0() {
        return this.imageComparisonSearch;
    }
    

    function setImageComparisonSearch_1(imageComparisonSearch) {
        this.imageComparisonSearch = imageComparisonSearch;
    }
}


