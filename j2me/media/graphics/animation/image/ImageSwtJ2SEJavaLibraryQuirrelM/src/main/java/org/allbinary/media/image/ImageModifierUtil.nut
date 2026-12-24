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
    logUtil = null;
    imageCopyUtil = null;
    features = null;

    function initFields_ImageModifierUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.imageCopyUtil = ::ImageCopyUtil.getInstance_0();
        this.features = ::Features.getInstance_0();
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
        local newBufferedImage = null;
        if (image.isMutable_0()) {
            local swtImage = image;
            newBufferedImage = swtImage.getImage_0();
        } else {
            local swtImage = image;
            newBufferedImage = swtImage.getImage_0();
        }
        local r = basicColor.red;
        local g = basicColor.green;
        local b = basicColor.blue;
        local width = image.getWidth_0();
        local height = image.getHeight_0();
        local imageData = newBufferedImage.getImageData_0();
        if ((imageData.depth == 24)) {
            local rx = 0;
            local gx = 0;
            local bx = 0;
            local index3 = 0;
            for (local index = 0; (index < width); index++) {
                for (local index2 = 0; (index2 < height); index2++) {
                    index3 = ::jint((::jint(index2 * imageData.bytesPerLine)) + (::jint(index * 4)));
                    rx = ::jint(((::jint(imageData.data[index3]) & 0xFF)) << (16 & 31));
                    gx = ::jint(((::jint(imageData.data[::jint(index3 + 1)]) & 0xFF)) << (8 & 31));
                    bx = ((::jint(imageData.data[::jint(index3 + 2)]) & 0xFF));
                    if ((((rx != 0) || (gx != 0)) || (bx != 0))) {
                        imageData.data[index3] = ::jbyte(r);
                        imageData.data[::jint(index3 + 1)] = ::jbyte(g);
                        imageData.data[::jint(index3 + 2)] = ::jbyte(b);
                    }
                }
            }
        }
    }
    

    function changeColor_4(unusedOriginalImage, image, imageIndex, basicColor) {
        if (this.features.isFeature_1(::OpenGLFeatureFactory.getInstance_0().OPENGL)) {
            if ((image.getType_0() >= ::OpenGLESImage.staticGet_TYPE())) {
                local openGLESImage = ::SwtOpenGLESImageBridge.getOpenGLESImage_1(image);
                openGLESImage.imageProcessor = ::ModifierOpenGLESImageProcessor.getInstance_0();
                { let jso1 = openGLESImage.openGLESImageProperties; jso1.redf = basicColor.getRedComponent_0() };
                { let jso1 = openGLESImage.openGLESImageProperties; jso1.greenf = basicColor.getGreenComponent_0() };
                { let jso1 = openGLESImage.openGLESImageProperties; jso1.bluef = basicColor.getBlueComponent_0() };
                return;
            }
        }
        local newBufferedImage = null;
        if (image.isMutable_0()) {
            local swtImage = image;
            newBufferedImage = swtImage.getImage_0();
        } else {
            local swtImage = image;
            newBufferedImage = swtImage.getImage_0();
        }
        local MAX = 255.0;
        local r = ::jtofloat((MAX != 0 ? (::jtofloat(basicColor.red)) / MAX : ::jfdiv((::jtofloat(basicColor.red)), MAX)));
        local g = ::jtofloat((MAX != 0 ? (::jtofloat(basicColor.green)) / MAX : ::jfdiv((::jtofloat(basicColor.green)), MAX)));
        local b = ::jtofloat((MAX != 0 ? (::jtofloat(basicColor.blue)) / MAX : ::jfdiv((::jtofloat(basicColor.blue)), MAX)));
        local rx = 0;
        local gx = 0;
        local bx = 0;
        local imageData = newBufferedImage.getImageData_0();
        if ((imageData.depth == 24)) {
            local size = imageData.data.len();
            for (local index = 0; (index < size); index += (index <= 2147483643 ? 4 : 4 - 4294967296)) {
                rx = ::jint(((::jint(imageData.data[index]) & 0xFF)) << (16 & 31));
                gx = ::jint(((::jint(imageData.data[::jint(index + 1)]) & 0xFF)) << (8 & 31));
                bx = ((::jint(imageData.data[::jint(index + 2)]) & 0xFF));
                rx = ::jd2i(::jtofloat(rx * r));
                gx = ::jd2i(::jtofloat(gx * g));
                bx = ::jd2i(::jtofloat(bx * b));
                imageData.data[index] = ::jbyte(rx);
                imageData.data[::jint(index + 1)] = ::jbyte(gx);
                imageData.data[::jint(index + 2)] = ::jbyte(bx);
            }
        }
    }
    

    function setAlpha_4(unusedOriginalImage, image, imageIndex, alphaInt) {
        if (this.features.isFeature_1(::OpenGLFeatureFactory.getInstance_0().OPENGL)) {
            if ((image.getType_0() >= ::OpenGLESImage.staticGet_TYPE())) {
                local openGLESImage = ::SwtOpenGLESImageBridge.getOpenGLESImage_1(image);
                openGLESImage.imageProcessor = ::ModifierOpenGLESImageProcessor.getInstance_0();
                openGLESImage.openGLESImageProperties.alphaf = ::jtofloat(::jfdiv((::jtofloat(alphaInt)), ::jtofloat(255.0)));
                return;
            }
        }
        this.setAlphaSWT_2(image, alphaInt);
    }
    

    function setAlphaSWT_2(image, alphaInt) {
        local alpha = ::jbyte(alphaInt);
        local newBufferedImage = null;
        if (image.isMutable_0()) {
            local swtImage = image;
            newBufferedImage = swtImage.getImage_0();
        } else {
            local swtImage = image;
            newBufferedImage = swtImage.getImage_0();
        }
        newBufferedImage.getImageData_0().alpha = alpha;
    }
    

    function getImageArray_1(originalImageArray) {
        try {
            local newImageArray = ::jnewarray(originalImageArray.len(), null);
            local size = newImageArray.len();
            local originalImage = null;
            for (local index = 0; (index < size); index++) {
                originalImage = originalImageArray[index];
                local image = this.imageCopyUtil.createImage_1(originalImage);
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


