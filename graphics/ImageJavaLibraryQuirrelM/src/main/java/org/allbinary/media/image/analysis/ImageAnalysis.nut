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

::ImageAnalysis <- class(::JObject) {
    static jclassname = "ImageAnalysis";
    static jpackage = "org.allbinary.media.image.analysis";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageAnalysis"];
    logUtil = null;

    function initFields_ImageAnalysis() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::ImageAnalysis.jclinitstate[0] != 3) {
            ::jclinit(::ImageAnalysis);
            if (!("ImageAnalysis.instance" in ::jstatic)) {
                ::jstatic["ImageAnalysis.instance"] <- null;
                ::jstatic["ImageAnalysis.instance"] <- ::ImageAnalysis().jinit_ImageAnalysis_0();
            }
        }
        return ::jstatic["ImageAnalysis.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageAnalysis.jclinitstate[0] != 3) ::jclinit(::ImageAnalysis);
        ::jstatic["ImageAnalysis.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageAnalysis, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageAnalysis.staticGet_instance();
    }
    

    function jinit_ImageAnalysis_0() {
        if (::ImageAnalysis.jclinitstate[0] != 3) ::jclinit(::ImageAnalysis);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageAnalysis();
        return this;
    }
    

    // jquirrel overload: [] ColorRangeInterface
    function process_2_jo1(bufferedImageArray, colorRangeInterface) {
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3((::CommonLabels.getInstance_0().START + ::jcall(colorRangeInterface, "toString_0")), this, commonStrings.PROCESS);
        local imageAnalysisResultsArray = ::jnewarray(bufferedImageArray.len(), null);
        for (local index = 0; (index < bufferedImageArray.len()); index++) {
            imageAnalysisResultsArray[index] = ::ImageAnalysis.process_2(bufferedImageArray[index], colorRangeInterface);
        }
        return imageAnalysisResultsArray;
    }
    

    // jquirrel overload: BufferedImage ColorRangeInterface
    function process_2_jo2(bufferedImage, colorRangeInterface) {
        if (::ImageAnalysis.jclinitstate[0] != 3) ::jclinit(::ImageAnalysis);
        local imageAnalysisResults = ::ImageAnalysisResults().jinit_ImageAnalysisResults_0();
        local redTotal = 0;
        local greenTotal = 0;
        local blueTotal = 0;
        for (local indexY = 0; (indexY < bufferedImage.getHeight_0()); indexY++) {
            for (local indexX = 0; (indexX < bufferedImage.getWidth_0()); indexX++) {
                local keyInteger = ::Integer.valueOf_1(bufferedImage.getRGB_2(indexX, indexY));
                local colorCacheable = ::ColorCacheFactory.getInstance_0().get_1(keyInteger);
                local color = colorCacheable.getColor_0();
                ::ImageAnalysis.processColorRangeResults_3(imageAnalysisResults, colorRangeInterface, color);
                ::ImageAnalysis.processImageColorResults_3(imageAnalysisResults.getImageColorResults_0(), colorRangeInterface, color);
                redTotal = (redTotal + color.getRed_0());
                greenTotal = (greenTotal + color.getGreen_0());
                blueTotal = (blueTotal + color.getBlue_0());
            }
        }
        local totalPixels = imageAnalysisResults.getImageColorRangeResults_0().getTotalPixelsChecked_0();
        local colorAverage = imageAnalysisResults.getImageColorResults_0().getColorAverage_0();
        colorAverage.setAvgRed_1(::jtofloat(::jfdiv(::jtofloat(redTotal), (::jtofloat(totalPixels)).tofloat())));
        colorAverage.setAvgGreen_1(::jtofloat(::jfdiv(::jtofloat(greenTotal), (::jtofloat(totalPixels)).tofloat())));
        colorAverage.setAvgBlue_1(::jtofloat(::jfdiv(::jtofloat(blueTotal), (::jtofloat(totalPixels)).tofloat())));
        return imageAnalysisResults;
    }

    // Quirrel: Java overloads of process_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function process_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "[] ColorRangeInterface")) return this.process_2_jo1(jarg0, jarg1);
        return this.process_2_jo2(jarg0, jarg1);
    }
    

    function processColorRangeResults_3(imageAnalysisResults, colorRangeInterface, color) {
        if (::ImageAnalysis.jclinitstate[0] != 3) ::jclinit(::ImageAnalysis);
        if (colorRangeInterface.isInRange_1(color)) {
            imageAnalysisResults.getImageColorRangeResults_0().addMatchingPixelsChecked_0();
        } else {
        }
        imageAnalysisResults.getImageColorRangeResults_0().addTotalPixelsChecked_0();
    }
    

    function processImageColorResults_3(imageColorResults, colorRangeInterface, color) {
        if (::ImageAnalysis.jclinitstate[0] != 3) ::jclinit(::ImageAnalysis);
        if ((color.getRed_0() < imageColorResults.getColorRange_0().getMinRed_0())) {
            imageColorResults.getColorRange_0().setMinRed_1(color.getRed_0());
        }
        if ((color.getGreen_0() < imageColorResults.getColorRange_0().getMinGreen_0())) {
            imageColorResults.getColorRange_0().setMinGreen_1(color.getGreen_0());
        }
        if ((color.getBlue_0() < imageColorResults.getColorRange_0().getMinBlue_0())) {
            imageColorResults.getColorRange_0().setMinBlue_1(color.getBlue_0());
        }
        if ((color.getRed_0() > imageColorResults.getColorRange_0().getMaxRed_0())) {
            imageColorResults.getColorRange_0().setMaxRed_1(color.getRed_0());
        }
        if ((color.getGreen_0() > imageColorResults.getColorRange_0().getMaxGreen_0())) {
            imageColorResults.getColorRange_0().setMaxGreen_1(color.getGreen_0());
        }
        if ((color.getBlue_0() > imageColorResults.getColorRange_0().getMaxBlue_0())) {
            imageColorResults.getColorRange_0().setMaxBlue_1(color.getBlue_0());
        }
    }
}


