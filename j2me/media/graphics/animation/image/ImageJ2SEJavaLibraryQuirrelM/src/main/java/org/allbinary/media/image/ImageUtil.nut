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
// package org.allbinary.media.image

::ImageUtil <- class(::JObject) {
    static jclassname = "ImageUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageUtil"];
    commonStrings = null;
    commonSeps = null;
    IIOIMAGE_POOL_NAME = null;
    CREATE_BUFFERED_IMAGE = null;

    function initFields_ImageUtil() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME";
        this.CREATE_BUFFERED_IMAGE = "createBufferedImage";
    }
    function staticGet_instance() {
        if (::ImageUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageUtil);
            if (!("ImageUtil.instance" in ::jstatic)) {
                ::jstatic["ImageUtil.instance"] <- null;
                ::jstatic["ImageUtil.instance"] <- ::ImageUtil().jinit_ImageUtil_0();
            }
        }
        return ::jstatic["ImageUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageUtil.jclinitstate[0] != 3) ::jclinit(::ImageUtil);
        ::jstatic["ImageUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageUtil.staticGet_instance();
    }
    

    function jinit_ImageUtil_0() {
        if (::ImageUtil.jclinitstate[0] != 3) ::jclinit(::ImageUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageUtil();
        return this;
    }
    

    function getDefaultConfiguration_0() {
        local ge = ::GraphicsEnvironment.getLocalGraphicsEnvironment_0();
        local gd = ge.getDefaultScreenDevice_0();
        return gd.getDefaultConfiguration_0();
    }
    

    function create_2(width, height) {
        local graphicsConfiguration = this.getDefaultConfiguration_0();
        return graphicsConfiguration.createCompatibleImage_3(width, height, ::Transparency.staticGet_TRANSLUCENT());
    }
    

    function createBufferedImageForResize_3(bufferedImageArray, percent, scale) {
        local size = bufferedImageArray.len();
        local scaledBufferedImageArray = ::jnewarray(size, null);
        local bufferedImage = null;
        for (local index = 0; (index < size); index++) {
            bufferedImage = bufferedImageArray[index];
            local newWidth = ((::jint(bufferedImage.getWidth_0() * percent) / 100));
            local newHeight = ((::jint(bufferedImage.getHeight_0() * percent) / 100));
            scaledBufferedImageArray[index] = this.createBufferedImage_4(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    function createBufferedImage2_3(bufferedImageArray, percent, scale) {
        local size = bufferedImageArray.len();
        local scaledBufferedImageArray = ::jnewarray(size, null);
        local bufferedImage = null;
        for (local index = 0; (index < size); index++) {
            bufferedImage = bufferedImageArray[index];
            local newWidth = ::jd2i((::jtofloat(::jtofloat(bufferedImage.getWidth_0()) * percent)));
            local newHeight = ::jd2i((::jtofloat(::jtofloat(bufferedImage.getHeight_0()) * percent)));
            scaledBufferedImageArray[index] = this.createBufferedImage_4(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    function createBufferedImage3_4(bufferedImageArray, width, height, scale) {
        local size = bufferedImageArray.len();
        local scaledBufferedImageArray = ::jnewarray(size, null);
        for (local index = 0; (index < size); index++) {
            scaledBufferedImageArray[index] = this.createBufferedImage_4(bufferedImageArray[index], width, height, scale);
        }
        return scaledBufferedImageArray;
    }
    

    function createBufferedImageForSave_3(bufferedImage, newWidth, newHeight) {
        return this.createBufferedImage_4(bufferedImage, newWidth, newHeight, true);
    }
    

    function createBufferedImage_4(bufferedImage, newWidth, newHeight, scale) {
        return this.createBufferedImageAllowTranslate_5(bufferedImage, newWidth, newHeight, scale, false);
    }
    

    function createBufferedImageAllowTranslate_5(bufferedImage, newWidth, newHeight, scale, allowTranslate) {
        local width = (bufferedImage.getWidth_0()).tofloat();
        local height = (bufferedImage.getHeight_0()).tofloat();
        local d_newWidth = (newWidth).tofloat();
        local d_newHeight = (newHeight).tofloat();
        local widthRatio = (width != 0 ? d_newWidth / width : ::jfdiv(d_newWidth, width));
        local heightRatio = (height != 0 ? d_newHeight / height : ::jfdiv(d_newHeight, height));
        local ratioX = 1.0;
        local ratioY = 1.0;
        if (scale) {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        local affineTransform = ::AffineTransform.getScaleInstance_2(ratioX, ratioY);
        if ((!scale && allowTranslate)) {
            local dx = ((((newWidth).tofloat() - width)) / (2.0).tofloat());
            local dy = ((((newHeight).tofloat() - height)) / (2.0).tofloat());
            affineTransform.translate_2(dx, dy);
        }
        local newBufferedImage = ::BufferedImage().jinit_BufferedImage_3(newWidth, newHeight, ::BufferedImage.staticGet_TYPE_INT_ARGB_PRE());
        local graphics = newBufferedImage.createGraphics_0();
        graphics.drawRenderedImage_2(bufferedImage, affineTransform);
        return newBufferedImage;
    }
    

    function createBufferedImageWithLargerCanvas_3(bufferedImage, newWidth, newHeight) {
        local width = (bufferedImage.getWidth_0()).tofloat();
        local height = (bufferedImage.getHeight_0()).tofloat();
        local d_newWidth = (newWidth).tofloat();
        local d_newHeight = (newHeight).tofloat();
        local widthRatio = (width != 0 ? d_newWidth / width : ::jfdiv(d_newWidth, width));
        local heightRatio = (height != 0 ? d_newHeight / height : ::jfdiv(d_newHeight, height));
        local dx2 = ::jd2i((((newWidth).tofloat() - width)));
        local dy2 = ::jd2i((((newHeight).tofloat() - height)));
        local dx = (dx2 / 2);
        local dy = (dy2 / 2);
        local dx4 = (dx2 / 4);
        local dy4 = (dy2 / 4);
        local newBufferedImage = ::BufferedImage().jinit_BufferedImage_3(newWidth, newHeight, ::BufferedImage.staticGet_TYPE_INT_ARGB_PRE());
        local graphics = newBufferedImage.createGraphics_0();
        graphics.drawImage_4(bufferedImage, dx4, dy4, null);
        return newBufferedImage;
    }
    

    function convertToBufferedImage_1(toolkitImage) {
        if ((toolkitImage == null)) {
            return null;
        }
        local bufferedImage = ::BufferedImage().jinit_BufferedImage_3(toolkitImage.getWidth_1(null), toolkitImage.getHeight_1(null), ::BufferedImage.staticGet_TYPE_INT_ARGB());
        local g2d = bufferedImage.createGraphics_0();
        g2d.drawImage_4(toolkitImage, 0, 0, null);
        g2d.dispose_0();
        return bufferedImage;
    }
    

    function getBufferedImage_1(image) {
        local bufferedImage = null;
        if (image.isMutable_0()) {
            local j2seImage = image;
            bufferedImage = j2seImage.getImage_0();
        } else {
            local j2seImage = image;
            bufferedImage = j2seImage.getImage_0();
        }
        return bufferedImage;
    }
    

    function toString_1(bufferedImage) {
        local commonLabels = ::CommonLabels.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(" BufferedImage -");
        stringBuffer.append_1(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint_1(bufferedImage.getWidth_0());
        stringBuffer.append_1(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint_1(bufferedImage.getHeight_0());
        stringBuffer.append_1(" Type: ");
        stringBuffer.appendint_1(bufferedImage.getType_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


