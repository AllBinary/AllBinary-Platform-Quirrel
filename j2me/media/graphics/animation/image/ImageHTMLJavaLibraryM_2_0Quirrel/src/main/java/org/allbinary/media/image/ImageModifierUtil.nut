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
    logUtil = null;
    commonStrings = null;
    resourceCallbackStrings = null;
    playnUtil = null;
    alphaArray = null;

    function initFields_ImageModifierUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.resourceCallbackStrings = ::ResourceCallbackStrings.getInstance_0();
        this.playnUtil = ::HTMLPlaynUtil.getInstance_0();
        ;
    }

    function jinit_ImageModifierUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageModifierUtil();
        return this;
    }
    

    function getInstanceOrCreate_0() {
        return ::ImageModifierUtil().jinit_ImageModifierUtil_0();
    }
    

    function setColor_4(unusedOriginalImage, image, imageIndex, basicColor) {
    }
    

    function changeColor_4(unusedOriginalImage, image, imageIndex, basicColor) {
    }
    

    function setAlpha_4(originalImage, image, imageIndex, alpha) {
        local alphaF = ::jtofloat(alpha);
        local alphaFloat = ::jtofloat((alphaF / (255.0).tofloat()));
        this.setAlphaF_4(originalImage, image, imageIndex, alphaFloat);
    }
    

    function setAlphaF_4(originalImage, image, imageIndex, alpha) {
        if (this.alphaArray[imageIndex]) {
            this.alphaArray[imageIndex] = false;
            this.setAlpha2_4(originalImage, image, imageIndex, alpha);
        }
    }
    

    function setAlpha2_4(originalImage, image, imageIndex, alpha) {
        local htmlImage = image;
        local canvasImage = htmlImage.getImage_0();
        local originalPlaynImage = (originalImage).getImage_0();
        local canvas = this.playnUtil.getCanvas_1(canvasImage);
        canvas.clear_0();
        canvas.setAlpha_1(alpha);
        canvas.draw_3(originalPlaynImage, 0, 0);
    }
    

    function setAlpha3_2(image, alpha) {
        local alphaF = alpha;
        local alphaFloat = ::jtofloat((alphaF / (255.0).tofloat()));
        local htmlImage = image;
        local canvasImage = htmlImage.getImage_0();
        local canvas = this.playnUtil.getCanvas_1(canvasImage);
        canvas.setAlpha_1(alphaFloat);
    }
    

    function getImageArray_1(originalImageArray) {
        local size = originalImageArray.len();
        this.alphaArray = ::jnewarray(size, false);
        local imageArray = ::jnewarray(size, null);
        for (local index = 0; (index < size); index++) {
            imageArray[index] = originalImageArray[index];
            this.handleImage_3(imageArray, index, originalImageArray[index]);
        }
        return imageArray;
    }
    

    function handleImage_3(imageArray, index, image) {
        local image3 = (image).getImage_0();
        if ((image3 != null)) {
            if (((image3.isReady_0() || ((image3.width_0() + image3.height_0()) <= 0)) || (::jcall(image, "getName_0") == this.resourceCallbackStrings.FROM_DATA))) {
                this.copy_4(imageArray, index, image, image3);
            } else {
                local callback = ::ImageModifierUtil_ImageCopyCallback().jinit_ImageModifierUtil_ImageCopyCallback_6(this, this, imageArray, index, image, image3);
                image3.addCallback_1(callback);
            }
        } else {
            this.logUtil.putF_3((this.resourceCallbackStrings.NULL + ::jstr(image.isMutable_0())), this, this.resourceCallbackStrings.HANDLE_IMAGE);
        }
    }
    

    function copy_4(imageArray, index, image, image3) {
        try {
            local image2 = ::Image.createImageWH_2(::jint(image3.width_0()), ::jint(image3.height_0()));
            local graphics = image2.getGraphics_0();
            graphics.drawImage_4(image, 0, 0, ::Anchor.staticGet_TOP_LEFT());
            imageArray[index] = image2;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.putF_3((this.commonStrings.EXCEPTION_LABEL + this.resourceCallbackStrings.DONE), this, this.resourceCallbackStrings.HANDLE_IMAGE);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function reset_0() {
        local size = this.alphaArray.len();
        for (local index = 0; (index < size); index++) {
            this.alphaArray[index] = true;
        }
    }
}

::ImageModifierUtil_ImageCopyCallback <- class(::JObject) {
    static jclassname = "ImageModifierUtil_ImageCopyCallback";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " Callback ";
    jouter = null;
    imageModifierUtil = null;
    imageArray = null;
    index = 0;
    image = null;
    image3 = null;

    function initFields_ImageModifierUtil_ImageCopyCallback() {
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_ImageModifierUtil_ImageCopyCallback_6(jouter, imageModifierUtil, imageArray, index, image, image3) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageModifierUtil_ImageCopyCallback();
            this.jouter = jouter;
            this.imageModifierUtil = imageModifierUtil;
            this.imageArray = imageArray;
            this.index = index;
            this.image = image;
            this.image3 = image3;
            return this;
        }
        

        function onSuccess_1(resource) {
            local logUtil = ::LogUtil.getInstance_0();
            local resourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings;
            logUtil.putF_3((resourceCallbackStrings.DONE + ::jcall(this.image, "getName_0")), this, resourceCallbackStrings.HANDLE_IMAGE);
            this.imageModifierUtil.copy_4(this.imageArray, this.index, this.image, this.image3);
        }
        

        function onFailure_1(e) {
            local logUtil = ::LogUtil.getInstance_0();
            local resourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings;
            logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.imageModifierUtil.commonStrings.EXCEPTION_LABEL).append_1(resourceCallbackStrings.ERROR).append_1(::jcall(this.image, "getName_0")), "toString_0"), this, resourceCallbackStrings.HANDLE_IMAGE, e);
        }
}


