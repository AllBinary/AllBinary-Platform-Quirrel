/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.image

::ImageModifierUtil <- class(::JObject) {
    static jclassname = "ImageModifierUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageModifierUtil"];
    imageUtil = null;
    colorArray = null;

    function initFields_ImageModifierUtil() {
        this.imageUtil = ::ImageUtil.getInstance_0();
        this.colorArray = ::jnewarray(1, 0);
    }

    function jinit_ImageModifierUtil_0() {
        if (::ImageModifierUtil.jclinitstate[0] != 3) ::jclinit(::ImageModifierUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageModifierUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ImageModifierUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageModifierUtil);
            if (!("ImageModifierUtil.instance" in ::jstatic)) {
                ::jstatic["ImageModifierUtil.instance"] <- null;
                ::jstatic["ImageModifierUtil.instance"] <- ::ImageModifierUtil().jinit_ImageModifierUtil_0();
            }
        }
        return ::jstatic["ImageModifierUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageModifierUtil.jclinitstate[0] != 3) ::jclinit(::ImageModifierUtil);
        ::jstatic["ImageModifierUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageModifierUtil, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        return ::ImageModifierUtil.staticGet_instance();
    }
    

    function setBasicColorP_1(basicColor) {
    }
    

    function setColor_4(unusedOriginalImage, image, imageIndex, basicColor) {
        local newBufferedImage = this.imageUtil.getBufferedImage_1(image);
        local r = basicColor.red;
        local g = basicColor.green;
        local b = basicColor.blue;
        local width = image.getWidth_0();
        local height = image.getHeight_0();
        local colorModel = null;
        local dataElements = null;
        local ax = 0;
        local rx = 0;
        local gx = 0;
        local bx = 0;
        for (local index = 0; (index < width); index++) {
            for (local index2 = 0; (index2 < height); index2++) {
                colorModel = newBufferedImage.getColorModel_0();
                dataElements = newBufferedImage.getRaster_0().getDataElements_3(index, index2, null);
                ax = colorModel.getAlpha_1(dataElements);
                rx = colorModel.getRed_1(dataElements);
                gx = colorModel.getGreen_1(dataElements);
                bx = colorModel.getBlue_1(dataElements);
                if ((((rx != 0) || (gx != 0)) || (bx != 0))) {
                    newBufferedImage.setRGB_3(index, index2, ((((::jint(ax << (24 & 31))) | (::jint(r << (16 & 31)))) | (::jint(g << (8 & 31)))) | ::jint((b))));
                }
            }
        }
    }
    

    function changeColor_4(unusedOriginalImage, image, imageIndex, basicColor) {
        local newBufferedImage = this.imageUtil.getBufferedImage_1(image);
        local MAX = 255.0;
        local r = ::jtofloat((MAX != 0 ? (::jtofloat(basicColor.red)) / MAX : ::jfdiv((::jtofloat(basicColor.red)), MAX)));
        local g = ::jtofloat((MAX != 0 ? (::jtofloat(basicColor.green)) / MAX : ::jfdiv((::jtofloat(basicColor.green)), MAX)));
        local b = ::jtofloat((MAX != 0 ? (::jtofloat(basicColor.blue)) / MAX : ::jfdiv((::jtofloat(basicColor.blue)), MAX)));
        local width = image.getWidth_0();
        local height = image.getHeight_0();
        local colorModel = null;
        local dataElements = null;
        local ax = 0;
        local rx = 0;
        local gx = 0;
        local bx = 0;
        for (local index = 0; (index < width); index++) {
            for (local index2 = 0; (index2 < height); index2++) {
                colorModel = newBufferedImage.getColorModel_0();
                dataElements = newBufferedImage.getRaster_0().getDataElements_3(index, index2, null);
                ax = colorModel.getAlpha_1(dataElements);
                rx = colorModel.getRed_1(dataElements);
                gx = colorModel.getGreen_1(dataElements);
                bx = colorModel.getBlue_1(dataElements);
                rx = ::jd2i(::jtofloat(rx * r));
                gx = ::jd2i(::jtofloat(gx * g));
                bx = ::jd2i(::jtofloat(bx * b));
                newBufferedImage.setRGB_3(index, index2, ((((::jint(ax << (24 & 31))) | (::jint(rx << (16 & 31)))) | (::jint(gx << (8 & 31)))) | (bx)));
            }
        }
    }
    

    function setAlpha_4(unusedOriginalImage, image, imageIndex, alphaInt) {
        local alpha = ::jbyte(alphaInt);
        local newBufferedImage = this.imageUtil.getBufferedImage_1(image);
        local width = image.getWidth_0();
        local height = image.getHeight_0();
        local raster = newBufferedImage.getAlphaRaster_0();
        for (local index = 0; (index < width); index++) {
            for (local index2 = 0; (index2 < height); index2++) {
                raster.getPixel_3(index, index2, this.colorArray);
                this.colorArray[0] = (::jint(alpha) & this.colorArray[0]);
                raster.setPixel_3(index, index2, this.colorArray);
            }
        }
    }
    

    function getImageArray_1(originalImageArray) {
        try {
            local newImageArray = ::jnewarray(originalImageArray.len(), null);
            local size = newImageArray.len();
            local originalImage = null;
            for (local index = 0; (index < size); index++) {
                originalImage = originalImageArray[index];
                local image = ::ImageCreationUtil.getInstance_0().createImageWH_2(originalImage.getWidth_0(), originalImage.getHeight_0());
                image.getGraphics_0().drawImage_4(originalImage, 0, 0, ::Anchor.staticGet_TOP_LEFT());
                newImageArray[index] = image;
            }
            return newImageArray;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.putOE_4(commonStrings.EXCEPTION, this, "getImageArray", e);
            return originalImageArray;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function handleImage_3(imageArray, index, image) {
    }
    

    function reset_0() {
    }
}


