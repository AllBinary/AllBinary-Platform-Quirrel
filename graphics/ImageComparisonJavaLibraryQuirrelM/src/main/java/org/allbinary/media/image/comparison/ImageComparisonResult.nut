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

::ImageComparisonResult <- class(::JObject) {
    static jclassname = "ImageComparisonResult";
    static jpackage = "org.allbinary.media.image.comparison";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    bufferedImages = null;
    name = null;
    isSameHeight = false;
    isSameWidth = false;
    imageHeight = 0;
    imageWidth = 0;
    nonMatchingPixelVector = null;
    frameOne = null;
    frameTwo = null;
    pixelsThatMatch = 0;
    pixelsIgnored = 0;
    tolerance = 0;
    matchingPercent = 0.0;

    function initFields_ImageComparisonResult() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.bufferedImages = ::jnewarray(2, null);
        ;
        this.isSameHeight = false;
        this.isSameWidth = false;
        ;
        ;
        ;
        ;
        ;
        this.pixelsThatMatch = 0;
        this.pixelsIgnored = 0;
        this.tolerance = 0;
        this.matchingPercent = ::jtofloat(::jint(-1));
    }
    

    function jinit_ImageComparisonResult_6(name, bufferedImage, bufferedImage2, frameOne, frameTwo, tolerance) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageComparisonResult();
        this.name = name;
        this.nonMatchingPixelVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.bufferedImages[0] = bufferedImage;
        this.bufferedImages[1] = bufferedImage2;
        this.frameOne = frameOne;
        this.frameTwo = frameTwo;
        this.setTolerance_1(0);
        local imageHeight = bufferedImage.getHeight_0();
        local imageWidth = bufferedImage.getWidth_0();
        if ((bufferedImage.getHeight_0() != bufferedImage2.getHeight_0())) {
            this.isSameHeight = false;
            if ((imageHeight > bufferedImage2.getHeight_0())) {
                imageHeight = bufferedImage2.getHeight_0();
            }
        } else {
            this.isSameHeight = true;
        }
        if ((bufferedImage.getWidth_0() != bufferedImage2.getWidth_0())) {
            this.isSameWidth = false;
            if ((imageWidth > bufferedImage2.getWidth_0())) {
                imageWidth = bufferedImage2.getWidth_0();
            }
        } else {
            this.isSameWidth = true;
        }
        this.imageWidth = imageWidth;
        this.imageHeight = imageHeight;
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
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1("ImageComparisonInfo: ").append_1(this.name).append_1(" Number Of Matching Pixels: ").appendint_1(this.pixelsThatMatch).append_1("\nNumber Of Non-Matching Pixels: ").appendint_1(this.getNonMatchingPixelVector_0().size_0()).append_1("\nNumber Of Pixels Ignored: ").appendint_1(this.pixelsIgnored).append_1("\nMatching Percentage: ").appendfloat_1(this.getMatchingPercent_0()), "toString_0");
    }
    

    function getBufferedImages_0() {
        return this.bufferedImages;
    }
    

    function getTolerance_0() {
        return this.tolerance;
    }
    

    function setTolerance_1(tolerance) {
        this.tolerance = tolerance;
    }
    

    function getFrameOne_0() {
        return this.frameOne;
    }
    

    function getFrameTwo_0() {
        return this.frameTwo;
    }
}


