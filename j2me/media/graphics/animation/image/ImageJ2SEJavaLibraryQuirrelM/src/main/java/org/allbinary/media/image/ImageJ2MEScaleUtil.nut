/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2023 AllBinary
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

::ImageJ2MEScaleUtil <- class(::JObject) {
    static jclassname = "ImageJ2MEScaleUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageJ2MEScaleUtil"];

    function initFields_ImageJ2MEScaleUtil() {
    }
    function staticGet_instance() {
        if (::ImageJ2MEScaleUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageJ2MEScaleUtil);
            if (!("ImageJ2MEScaleUtil.instance" in ::jstatic)) {
                ::jstatic["ImageJ2MEScaleUtil.instance"] <- null;
                ::jstatic["ImageJ2MEScaleUtil.instance"] <- ::ImageJ2MEScaleUtil().jinit_ImageJ2MEScaleUtil_0();
            }
        }
        return ::jstatic["ImageJ2MEScaleUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageJ2MEScaleUtil.jclinitstate[0] != 3) ::jclinit(::ImageJ2MEScaleUtil);
        ::jstatic["ImageJ2MEScaleUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageJ2MEScaleUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageJ2MEScaleUtil.staticGet_instance();
    }
    

    function jinit_ImageJ2MEScaleUtil_0() {
        if (::ImageJ2MEScaleUtil.jclinitstate[0] != 3) ::jclinit(::ImageJ2MEScaleUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageJ2MEScaleUtil();
        return this;
    }
    

    function scaleArray_3(images, width, height) {
        local scaledImages = ::jnewarray(images.len(), null);
        for (local index = images.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            scaledImages[index] = this.scale_3(images[index], width, height);
        }
        return scaledImages;
    }
    

    function scale_3(image, width, height) {
        local sourceWidth = image.getWidth_0();
        local sourceHeight = image.getHeight_0();
        local originalData = ::jnewarray(::jint(image.getWidth_0() * image.getHeight_0()), 0);
        image.getRGB_7(originalData, 0, image.getWidth_0(), 0, 0, image.getWidth_0(), image.getHeight_0());
        local scaledData = ::jnewarray(::jint(width * height), 0);
        local heightRatioFactor = ::jint((::jint(8 * sourceHeight)) / height);
        local widthRatioFactor = ::jint((::jint(8 * sourceWidth)) / width);
        local scaledIndex = ::jint(scaledData.len() - 1);
        local dx = 0;
        local dy = 0;
        for (local index = height; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            dy = ((::jint(index * heightRatioFactor)) >> (3 & 31));
            for (local index2 = width; ((--index2 == -2147483649 ? (index2 += 4294967296) : index2) >= 0); ) {
                dx = ((::jint(index2 * widthRatioFactor)) >> (3 & 31));
                { let jix1 = scaledIndex--; scaledData[jix1] = originalData[::jint((::jint(sourceWidth * dy)) + dx)] };
            }
        }
        local scaledImage = ::Image.createRGBImage_4(scaledData, width, height, true);
        return scaledImage;
    }
}


