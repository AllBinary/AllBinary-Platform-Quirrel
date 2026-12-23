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
// package org.allbinary.image

::AnimationFactoryImageScaleUtil <- class(::JObject) {
    static jclassname = "AnimationFactoryImageScaleUtil";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    imageScaleUtil = null;

    function initFields_AnimationFactoryImageScaleUtil() {
        this.imageScaleUtil = ::ImageJ2MEScaleUtil.getInstance_0();
    }

    function jinit_AnimationFactoryImageScaleUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnimationFactoryImageScaleUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("AnimationFactoryImageScaleUtil.instance" in ::jstatic)) {
            ::jstatic["AnimationFactoryImageScaleUtil.instance"] <- null;
            ::jstatic["AnimationFactoryImageScaleUtil.instance"] <- ::AnimationFactoryImageScaleUtil().jinit_AnimationFactoryImageScaleUtil_0();
        }
        return ::jstatic["AnimationFactoryImageScaleUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AnimationFactoryImageScaleUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AnimationFactoryImageScaleUtil.staticGet_instance();
    }
    

    function createImage_5(image, width, height, scaleWidth, scaleHeight) {
        local scaledImage = null;
        if (((scaleWidth != 0) && (scaleHeight != 0))) {
            local scaleX = ::jtofloat(::jfdiv((::jtofloat(scaleWidth)), (::jtofloat(width))));
            local scaleY = ::jtofloat(::jfdiv((::jtofloat(scaleHeight)), (::jtofloat(height))));
            if (((((scaleX == ::jtofloat(1.0)) && (scaleY == ::jtofloat(1.0)))) || (((scaleX == ::jtofloat(0.0)) || (scaleY == ::jtofloat(0.0)))))) {
                scaledImage = image;
            } else {
                local scaledWidth = ::jd2i((::jtofloat(scaleX * ::jtofloat(width))));
                local scaledHeight = ::jd2i((::jtofloat(scaleY * ::jtofloat(height))));
                scaledImage = this.imageScaleUtil.scale_3(image, scaledWidth, scaledHeight);
            }
        } else {
            scaledImage = image;
        }
        return scaledImage;
    }
    

    function processAdjust_1(baseImageAnimationFactory) {
        local scaleProperties = baseImageAnimationFactory.getScalePropertiesP_0();
        if (((scaleProperties.scaleWidth != 0) && (scaleProperties.scaleHeight != 0))) {
            local animationFactoryInitializationVisitor = baseImageAnimationFactory.getAnimationFactoryInitializationVisitorP_0();
            local scaleX = ::jtofloat(::jfdiv((::jtofloat(scaleProperties.scaleWidth)), (::jtofloat(animationFactoryInitializationVisitor.width))));
            local scaleY = ::jtofloat(::jfdiv((::jtofloat(scaleProperties.scaleHeight)), (::jtofloat(animationFactoryInitializationVisitor.height))));
            if (((((scaleX == ::jtofloat(1.0)) && (scaleY == ::jtofloat(1.0)))) || (((scaleX == ::jtofloat(0.0)) || (scaleY == ::jtofloat(0.0)))))) {
            } else {
                animationFactoryInitializationVisitor.dx = ::jd2i((::jtofloat(::jtofloat(animationFactoryInitializationVisitor.originalDx) * scaleX)));
                animationFactoryInitializationVisitor.dy = ::jd2i((::jtofloat(::jtofloat(animationFactoryInitializationVisitor.originalDy) * scaleY)));
            }
        } else {
        }
    }
}


