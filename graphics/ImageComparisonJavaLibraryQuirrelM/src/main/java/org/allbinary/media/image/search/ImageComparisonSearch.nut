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

::ImageComparisonSearch <- class(::JObject) {
    static jclassname = "ImageComparisonSearch";
    static jpackage = "org.allbinary.media.image.search";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    isSameHeight = false;
    isSameWidth = false;
    pixelsThatMatch = 0;
    pixelsIgnored = 0;
    imageHeight = 0;
    imageWidth = 0;
    tolerance = 0;
    nonMatchingPixelVector = null;
    bufferedImages = null;
    matchingPercent = 0.0;

    function initFields_ImageComparisonSearch() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.isSameHeight = false;
        this.isSameWidth = false;
        this.pixelsThatMatch = 0;
        this.pixelsIgnored = 0;
        ;
        ;
        this.tolerance = 0;
        ;
        this.bufferedImages = null;
        this.matchingPercent = ::jtofloat(::jint(-1));
    }
    

    function jinit_ImageComparisonSearch_3(bufferedImage, bufferedImage2, tolerance) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageComparisonSearch();
        this.nonMatchingPixelVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.setBufferedImages_1(::jnewarray(2, null));
        this.getBufferedImages_0()[0] = bufferedImage;
        this.getBufferedImages_0()[1] = bufferedImage2;
        this.imageHeight = bufferedImage.getHeight_0();
        this.imageWidth = bufferedImage.getWidth_0();
        if ((bufferedImage.getHeight_0() != bufferedImage2.getHeight_0())) {
            this.isSameHeight = false;
            if ((this.imageHeight > bufferedImage2.getHeight_0())) {
                this.imageHeight = bufferedImage2.getHeight_0();
            }
        } else {
            this.isSameHeight = true;
        }
        if ((bufferedImage.getWidth_0() != bufferedImage2.getWidth_0())) {
            this.isSameWidth = false;
            if ((this.imageWidth > bufferedImage2.getWidth_0())) {
                this.imageWidth = bufferedImage2.getWidth_0();
            }
        } else {
            this.isSameWidth = true;
        }
        if ((!this.isSameWidth || !this.isSameHeight)) {
            local imageUtil = ::ImageUtil.getInstance_0();
            this.logUtil.putF_3("Images were not the same size? Most likely a resolution change.", this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF_3(("1: " + ::jcall(imageUtil, "toString_1", bufferedImage)), this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF_3(("2: " + ::jcall(imageUtil, "toString_1", bufferedImage2)), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function getMatchingPercent_0() {
        if ((this.matchingPercent == ::jtofloat(::jint(-1)))) {
            this.matchingPercent = ::jtofloat(::jtofloat(this.pixelsThatMatch) / ::jtofloat((::jint(this.imageWidth * this.imageHeight))));
        }
        return this.matchingPercent;
    }
    

    function add_1(pixel) {
        this.nonMatchingPixelVector.add_1(pixel);
    }
    

    function getNonMatchingPixelVector_0() {
        return this.nonMatchingPixelVector;
    }
    

    function toString_0() {
        return (((((((("ImageComparisonInfo: " + " Number Of Matching Pixels: ") + ::jstr(this.pixelsThatMatch)) + "\nNumber Of Non-Matching Pixels: ") + ::jstr(this.getNonMatchingPixelVector_0().size_0())) + "\nNumber Of Pixels Ignored: ") + ::jstr(this.pixelsIgnored)) + "\nMatching Percentage: ") + ::jfloatstr(this.getMatchingPercent_0(), true));
    }
    

    function getBufferedImages_0() {
        return this.bufferedImages;
    }
    

    function setBufferedImages_1(bufferedImages) {
        this.bufferedImages = bufferedImages;
    }
    

    function getTolerance_0() {
        return this.tolerance;
    }
    

    function setTolerance_1(tolerance) {
        this.tolerance = tolerance;
    }
}


