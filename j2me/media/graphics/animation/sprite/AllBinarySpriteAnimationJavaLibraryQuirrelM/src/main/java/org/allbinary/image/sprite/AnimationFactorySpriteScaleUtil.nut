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
// package org.allbinary.image.sprite

::AnimationFactorySpriteScaleUtil <- class(::JObject) {
    static jclassname = "AnimationFactorySpriteScaleUtil";
    static jpackage = "org.allbinary.image.sprite";
    static jinterfaces = " ";
    static jclinitstate = [0, "AnimationFactorySpriteScaleUtil"];
    imageCache = null;
    imageScaleUtil = null;
    openGLUtil = null;
    j2seMath = null;
    openGLESImageExclusionUtil = null;

    function initFields_AnimationFactorySpriteScaleUtil() {
        this.imageCache = ::ImageCacheFactory.getInstance_0();
        this.imageScaleUtil = ::ImageScaleUtil.getInstance_0();
        this.openGLUtil = ::OpenGLUtil.getInstance_0();
        this.j2seMath = ::J2SEMath.getInstance_0();
        this.openGLESImageExclusionUtil = ::OpenGLESImageExclusionUtil.getInstance_0();
    }

    function jinit_AnimationFactorySpriteScaleUtil_0() {
        if (::AnimationFactorySpriteScaleUtil.jclinitstate[0] != 3) ::jclinit(::AnimationFactorySpriteScaleUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnimationFactorySpriteScaleUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AnimationFactorySpriteScaleUtil.jclinitstate[0] != 3) {
            ::jclinit(::AnimationFactorySpriteScaleUtil);
            if (!("AnimationFactorySpriteScaleUtil.instance" in ::jstatic)) {
                ::jstatic["AnimationFactorySpriteScaleUtil.instance"] <- null;
                ::jstatic["AnimationFactorySpriteScaleUtil.instance"] <- ::AnimationFactorySpriteScaleUtil().jinit_AnimationFactorySpriteScaleUtil_0();
            }
        }
        return ::jstatic["AnimationFactorySpriteScaleUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AnimationFactorySpriteScaleUtil.jclinitstate[0] != 3) ::jclinit(::AnimationFactorySpriteScaleUtil);
        ::jstatic["AnimationFactorySpriteScaleUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AnimationFactorySpriteScaleUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AnimationFactorySpriteScaleUtil.staticGet_instance();
    }
    

    function createImage_5(image, width, height, scaleWidth, scaleHeight) {
        local spriteFactory = ::SpriteFactory.getInstance_0();
        local sprite = null;
        local scaledImage = null;
        if (((scaleWidth != 0) && (scaleHeight != 0))) {
            local scaleX = ::jtofloat(::jfdiv((::jtofloat(scaleWidth)), (::jtofloat(width))));
            local scaleY = ::jtofloat(::jfdiv((::jtofloat(scaleHeight)), (::jtofloat(height))));
            if (((((scaleX == ::jtofloat(1.0)) && (scaleY == ::jtofloat(1.0)))) || (((scaleX == ::jtofloat(0.0)) || (scaleY == ::jtofloat(0.0)))))) {
                scaledImage = this.openGLUtil.addImage_1(image);
                sprite = spriteFactory.createSprite_3(scaledImage, width, height);
            } else {
                if (this.openGLESImageExclusionUtil.isCustomScaling_1(image)) {
                    local width2 = this.j2seMath.round_1(::jtofloat(::jtofloat((scaleWidth)) - ::jtofloat(0.5)));
                    local height2 = this.j2seMath.round_1(::jtofloat(::jtofloat((scaleHeight)) - ::jtofloat(0.5)));
                    local multiplesOf16Width = (width2 / 16);
                    local by16Width = ::jint(multiplesOf16Width * 16);
                    scaleX = ::jtofloat(::jfdiv((::jtofloat(by16Width)), (::jtofloat(width)).tofloat()));
                    local multiplesOf16Height = (height2 / 16);
                    local by16Height = ::jint(multiplesOf16Height * 16);
                    scaleY = ::jtofloat(::jfdiv((::jtofloat(by16Height)), (::jtofloat(height)).tofloat()));
                    if ((scaleWidth < width)) {
                        scaleX = ::jtofloat(scaleX * ::jtofloat(2.35));
                    }
                    if ((scaleHeight < height)) {
                        scaleY = ::jtofloat(scaleY * ::jtofloat(2.35));
                    }
                }
                scaledImage = this.imageScaleUtil.createImage2_7(this.imageCache, image, scaleX, ::jtofloat(1.0), scaleY, ::jtofloat(1.0), true);
                sprite = spriteFactory.createSprite_3(scaledImage, ::jd2i((::jtofloat(::jtofloat(width) * scaleX))), ::jd2i((::jtofloat(::jtofloat(height) * scaleY))));
            }
        } else {
            scaledImage = this.openGLUtil.addImage_1(image);
            sprite = spriteFactory.createSprite_3(scaledImage, width, height);
        }
        return sprite;
    }
}


