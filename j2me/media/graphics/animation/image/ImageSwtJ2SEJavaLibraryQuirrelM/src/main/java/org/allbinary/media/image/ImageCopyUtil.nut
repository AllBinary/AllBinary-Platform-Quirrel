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

::ImageCopyUtil <- class(::JObject) {
    static jclassname = "ImageCopyUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageCopyUtil"];
    logUtil = null;
    commonStrings = null;
    gameFeatureFactory = null;
    features = null;
    openGLFeatureFactory = null;
    openGLUtil = null;
    openGLESImageExclusionUtil = null;
    NO_COPY = null;
    UNABLE = null;
    INFORMATION = null;
    LEADERBOARD = null;

    function initFields_ImageCopyUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
        this.features = ::Features.getInstance_0();
        this.openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        this.openGLUtil = ::OpenGLUtil.getInstance_0();
        this.openGLESImageExclusionUtil = ::OpenGLESImageExclusionUtil.getInstance_0();
        this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
        this.UNABLE = "Unable to scale image without dimensions";
        this.INFORMATION = "about_";
        this.LEADERBOARD = "leaderboard";
    }
    function staticGet_instance() {
        if (::ImageCopyUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageCopyUtil);
            if (!("ImageCopyUtil.instance" in ::jstatic)) {
                ::jstatic["ImageCopyUtil.instance"] <- null;
                ::jstatic["ImageCopyUtil.instance"] <- ::ImageCopyUtil().jinit_ImageCopyUtil_0();
            }
        }
        return ::jstatic["ImageCopyUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageCopyUtil.jclinitstate[0] != 3) ::jclinit(::ImageCopyUtil);
        ::jstatic["ImageCopyUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageCopyUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageCopyUtil.staticGet_instance();
    }
    

    function jinit_ImageCopyUtil_0() {
        if (::ImageCopyUtil.jclinitstate[0] != 3) ::jclinit(::ImageCopyUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageCopyUtil();
        return this;
    }
    

    function createImageForRotation_1(originalImage) {
        if (this.features.isFeature_1(this.openGLFeatureFactory.OPENGL)) {
            local image = originalImage;
            image = ::SwtOpenGLESImageBridge.addImage_2(this.openGLUtil, image);
            return image;
        } else {
            return this.createImage_1(originalImage);
        }
    }
    

    function createImage_1(originalImage) {
        if (!this.features.isFeature_1(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF_3(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        local originalImage2 = originalImage;
        if (this.features.isFeature_1(this.openGLFeatureFactory.OPENGL)) {
            if ((originalImage.getType_0() >= ::OpenGLESImage.staticGet_TYPE())) {
                local openGLESImage = ::SwtOpenGLESImageBridge.getOpenGLESImage_1(originalImage);
                originalImage2 = ::SwtOpenGLESImageBridge.getBitmapImage_1(openGLESImage);
            }
        }
        local image = null;
        if (originalImage2.isMutable_0()) {
            local originalMutableImage = originalImage2;
            image = ::SwtMutableImage().jinit_SwtMutableImage_1(::SwtDeviceComponent.createImage_1(originalMutableImage.image.getImageData_0()));
        } else {
            local originalImmutableImage = originalImage2;
            image = ::SwtMutableImage().jinit_SwtMutableImage_1(::SwtDeviceComponent.createImage_1(originalImmutableImage.image.getImageData_0()));
        }
        image = ::SwtOpenGLESImageBridge.addImage_2(this.openGLUtil, image);
        return image;
    }
    

    function createImageWH_4(originalImage, width, height, mutable) {
        local originalImage2 = originalImage;
        if (!this.features.isFeature_1(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF_3(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        if (this.features.isFeature_1(this.openGLFeatureFactory.OPENGL)) {
            if (::SwtOpenGLESImageBridge.isCustomScaling_2(this.openGLESImageExclusionUtil, originalImage)) {
                return this.createImage2_4(originalImage, width, height, mutable);
            }
            if ((originalImage.getType_0() >= ::OpenGLESImage.staticGet_TYPE())) {
                local openGLESImage = ::SwtOpenGLESImageBridge.getOpenGLESImage_1(originalImage);
                originalImage2 = ::SwtOpenGLESImageBridge.getBitmapImage_1(openGLESImage);
            }
        }
        local image = null;
        if ((originalImage2.isMutable_0() && mutable)) {
            local originalMutableImage = originalImage2;
            if ((originalMutableImage.getImage_0() != null)) {
                local imageData2 = originalMutableImage.image.getImageData_0();
                local imageData = imageData2.scaledTo_2(width, height);
                image = ::SwtMutableImage().jinit_SwtMutableImage_1(::SwtDeviceComponent.createImage_1(imageData));
            } else {
                image = ::SwtMutableImage().jinit_SwtMutableImage_2(::jcall(originalMutableImage, "getName_0"), ::PostLoadSwtMutableImageProcessor().jinit_PostLoadSwtMutableImageProcessor_1(originalMutableImage));
            }
        } else {
            local originalImmutableImage = originalImage2;
            if ((originalImmutableImage.getImage_0() != null)) {
                local imageData2 = originalImmutableImage.image.getImageData_0();
                if (((width > 0) && (height > 0))) {
                    local imageData = imageData2.scaledTo_2(width, height);
                    image = ::SwtImmutableImage().jinit_SwtImmutableImage_2(::jcall(originalImage, "getName_0"), ::SwtDeviceComponent.createImage_1(imageData));
                } else {
                    this.logUtil.putF_3(this.UNABLE, this, this.commonStrings.CONSTRUCTOR);
                    image = ::SwtImmutableImage().jinit_SwtImmutableImage_2(::jcall(originalImmutableImage, "getName_0"), ::PostLoadSwtImmutableImageProcessor().jinit_PostLoadSwtImmutableImageProcessor_1(originalImmutableImage));
                }
            } else {
                image = ::SwtImmutableImage().jinit_SwtImmutableImage_2(::jcall(originalImmutableImage, "getName_0"), ::PostLoadSwtImmutableImageProcessor().jinit_PostLoadSwtImmutableImageProcessor_1(originalImmutableImage));
            }
        }
        image = ::SwtOpenGLESImageBridge.addImage_2(this.openGLUtil, image);
        return image;
    }
    

    function createImage2_4(originalImage, width, height, mutable) {
        local originalImage2 = originalImage;
        if (!this.features.isFeature_1(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF_3(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        local image = null;
        if (this.features.isFeature_1(this.openGLFeatureFactory.OPENGL)) {
            local displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
            if ((originalImage.getType_0() >= ::OpenGLESImage.staticGet_TYPE())) {
                local openGLESImage = ::SwtOpenGLESImageBridge.getOpenGLESImage_1(originalImage);
                local openGLESImageProperties = openGLESImage.openGLESImageProperties;
                local openGLWidth = openGLESImage.openGLBitmap.getWidth_0();
                local openGLHeight = openGLESImage.openGLBitmap.getHeight_0();
                openGLESImageProperties.scaleX2 = (::jtofloat(::jfdiv((::jtofloat(width)), (::jtofloat(openGLWidth)).tofloat())));
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = (::jtofloat(::jfdiv((::jtofloat(height)), (::jtofloat(openGLHeight)).tofloat())));
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                openGLESImageProperties.scaleX = ::jtofloat(openGLESImageProperties.scaleX * ::jtofloat(0.75));
                openGLESImageProperties.scaleY = ::jtofloat(openGLESImageProperties.scaleY * ::jtofloat(0.75));
                if (((originalImage.getHeight_0() % 2) != 0)) {
                    openGLESImageProperties.scaleX2 = ::jtofloat(openGLESImageProperties.scaleX2 + ::jtofloat(::jfdiv(::jtofloat(1.0), (::jtofloat(openGLWidth)).tofloat())));
                    openGLESImageProperties.scaleY2 = ::jtofloat(openGLESImageProperties.scaleY2 + ::jtofloat(::jfdiv(::jtofloat(1.0), (::jtofloat(openGLHeight)).tofloat())));
                }
                image = ::SwtOpenGLESImageBridge.asImage_1(openGLESImage);
            } else {
                image = originalImage;
                local openGLESImage = ::SwtOpenGLESImageBridge.getOpenGLESImage_1(::SwtOpenGLESImageBridge.addImage_2(this.openGLUtil, image));
                local openGLESImageProperties = openGLESImage.openGLESImageProperties;
                openGLESImageProperties.scaleX2 = (::jtofloat(::jfdiv((::jtofloat(width)), (::jtofloat(openGLESImage.getWidth_0())).tofloat())));
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = (::jtofloat(::jfdiv((::jtofloat(height)), (::jtofloat(openGLESImage.getHeight_0())).tofloat())));
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                if (::jcall(::jcall(image, "getName_0"), "startsWith_1", this.INFORMATION)) {
                    openGLESImage.openGLESImageTranslate = ::OpenGLESDeviceImageTranslate().jinit_OpenGLESDeviceImageTranslate_0();
                    local openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate;
                    openGLESDeviceImageTranslate.translateX = ::jtofloat((openGLESImageProperties.scaleX != 0 ? ::jtofloat(::jfdiv((::jtofloat(displayInfoSingleton.getLastWidth_0())).tofloat(), ::jtofloat(1.4))) / openGLESImageProperties.scaleX : ::jfdiv(::jtofloat(::jfdiv((::jtofloat(displayInfoSingleton.getLastWidth_0())).tofloat(), ::jtofloat(1.4))), openGLESImageProperties.scaleX)));
                    openGLESDeviceImageTranslate.translateY = ::jtofloat((openGLESImageProperties.scaleY != 0 ? (::jtofloat((displayInfoSingleton.getLastHeight_0() / 4))).tofloat() / openGLESImageProperties.scaleY : ::jfdiv((::jtofloat((displayInfoSingleton.getLastHeight_0() / 4))).tofloat(), openGLESImageProperties.scaleY)));
                    openGLESImageProperties.scaleX = ::jtofloat(openGLESImageProperties.scaleX * ::jtofloat(0.25));
                    openGLESImageProperties.scaleY = ::jtofloat(openGLESImageProperties.scaleY * ::jtofloat(0.25));
                } else {
                    openGLESImageProperties.scaleX = ::jtofloat(openGLESImageProperties.scaleX * ::jtofloat(0.75));
                    openGLESImageProperties.scaleY = ::jtofloat(openGLESImageProperties.scaleY * ::jtofloat(0.75));
                    if (::jcall(::jcall(image, "getName_0"), "startsWith_1", this.LEADERBOARD)) {
                        openGLESImage.openGLESImageTranslate = ::OpenGLESDeviceImageTranslate().jinit_OpenGLESDeviceImageTranslate_0();
                        local openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate;
                        openGLESDeviceImageTranslate.translateX = ::jtofloat((openGLESImageProperties.scaleX != 0 ? (::jtofloat((::jint(-displayInfoSingleton.getLastWidth_0()) / 40))).tofloat() / openGLESImageProperties.scaleX : ::jfdiv((::jtofloat((::jint(-displayInfoSingleton.getLastWidth_0()) / 40))).tofloat(), openGLESImageProperties.scaleX)));
                    }
                    if (::jcall(::jcall(image, "getName_0"), "startsWith_1", this.LEADERBOARD)) {
                    } else {
                        openGLESImageProperties.scaleX = ::jtofloat(1.0);
                        openGLESImageProperties.scaleY = ::jtofloat(1.0);
                    }
                }
                image = ::SwtOpenGLESImageBridge.asImage_1(openGLESImage);
            }
        } else {
            if ((originalImage2.isMutable_0() && mutable)) {
                local originalMutableImage = originalImage2;
                if ((originalMutableImage.getImage_0() != null)) {
                    local imageData2 = originalMutableImage.image.getImageData_0();
                    local imageData = imageData2.scaledTo_2(width, height);
                    image = ::SwtMutableImage().jinit_SwtMutableImage_1(::SwtDeviceComponent.createImage_1(imageData));
                } else {
                    image = ::SwtMutableImage().jinit_SwtMutableImage_2(::jcall(originalMutableImage, "getName_0"), ::PostLoadSwtMutableImageProcessor().jinit_PostLoadSwtMutableImageProcessor_1(originalMutableImage));
                }
            } else {
                local originalImmutableImage = originalImage2;
                if ((originalImmutableImage.getImage_0() != null)) {
                    local imageData2 = originalImmutableImage.image.getImageData_0();
                    local imageData = imageData2.scaledTo_2(width, height);
                    image = ::SwtImmutableImage().jinit_SwtImmutableImage_2(::jcall(originalImage, "getName_0"), ::SwtDeviceComponent.createImage_1(imageData));
                } else {
                    image = ::SwtImmutableImage().jinit_SwtImmutableImage_2(::jcall(originalImmutableImage, "getName_0"), ::PostLoadSwtImmutableImageProcessor().jinit_PostLoadSwtImmutableImageProcessor_1(originalImmutableImage));
                }
            }
            image = ::SwtOpenGLESImageBridge.addImage_2(this.openGLUtil, image);
        }
        return image;
    }
    

    function createImageScale_3(originalImage, canvasScale, resize) {
        if (!this.features.isFeature_1(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF_3(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        local newWidth = ::jd2i((::jtofloat(::jtofloat(originalImage.getWidth_0()) * canvasScale)));
        local newHeight = ::jd2i((::jtofloat(::jtofloat(originalImage.getHeight_0()) * canvasScale)));
        if (resize) {
            if ((newWidth < newHeight)) {
                newWidth = newHeight;
            }
            if ((newHeight < newWidth)) {
                newHeight = newWidth;
            }
        }
        local image = this.createImageWH_4(originalImage, newWidth, newHeight, true);
        if (image.isMutable_0()) {
            local originalImageData = (originalImage.getImage_0()).getImageData_0();
            local mutableImage2 = image;
            local halfWidthDelta = ((::jint(newWidth - originalImage.getWidth_0())) / 2);
            local halfHeightDelta = ((::jint(newHeight - originalImage.getHeight_0())) / 2);
            local originalPixelArray = ::jnewarray(::jint(originalImage.getWidth_0() * originalImage.getHeight_0()), 0);
            local newPixelArray = ::jnewarray(::jint(image.getWidth_0() * image.getHeight_0()), 0);
            local width = originalImage.getWidth_0();
            local height = originalImage.getHeight_0();
            for (local i = 0; (i < height); i++) {
                originalImageData.getPixels_5(0, i, width, originalPixelArray, (::jint(i * width)));
            }
            for (local index = halfWidthDelta; (index < width); index++) {
                for (local index2 = halfHeightDelta; (index2 < height); index2++) {
                    { let jix1 = ::jint(index + (::jint(index2 * width))); newPixelArray[jix1] = originalPixelArray[::jint((::jint(index - halfWidthDelta)) + (::jint((::jint(index2 - halfHeightDelta)) * width)))] };
                }
            }
            (mutableImage2.getImage_0()).getImageData_0().setPixels_5(0, 0, image.getWidth_0(), newPixelArray, 0);
            return image;
        } else {
            local originalImmutableImage = image;
            local originalImageData = (originalImage.getImage_0()).getImageData_0();
            local halfWidthDelta = ((::jint(newWidth - originalImage.getWidth_0())) / 2);
            local halfHeightDelta = ((::jint(newHeight - originalImage.getHeight_0())) / 2);
            local originalPixelArray = ::jnewarray(::jint(originalImage.getWidth_0() * originalImage.getHeight_0()), 0);
            local newPixelArray = ::jnewarray(::jint(image.getWidth_0() * image.getHeight_0()), 0);
            local width = originalImage.getWidth_0();
            local height = originalImage.getHeight_0();
            for (local i = 0; (i < height); i++) {
                originalImageData.getPixels_5(0, i, width, originalPixelArray, (::jint(i * width)));
            }
            for (local index = halfWidthDelta; (index < width); index++) {
                for (local index2 = halfHeightDelta; (index2 < height); index2++) {
                    { let jix1 = ::jint(index + (::jint(index2 * width))); newPixelArray[jix1] = originalPixelArray[::jint((::jint(index - halfWidthDelta)) + (::jint((::jint(index2 - halfHeightDelta)) * width)))] };
                }
            }
            (originalImmutableImage.getImage_0()).getImageData_0().setPixels_5(0, 0, image.getWidth_0(), newPixelArray, 0);
            return image;
        }
    }
}


