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
// package org.allbinary.animation.image.sprite

::ImageCaptionIndexedAnimationFactory <- class(::JObject) {
    static jclassname = "ImageCaptionIndexedAnimationFactory";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    animationFactoryImageScaleUtil = null;
    animationFactorySpriteScaleUtil = null;
    captionImage = null;
    spriteMovieImage = null;
    frameWidth = 0;
    frameHeight = 0;
    captionDx = 0;
    captionDy = 0;
    dx = 0;
    dy = 0;
    time = 0;
    soundInterface = null;
    scaleProperties = null;
    animationBehaviorFactory = null;

    function initFields_ImageCaptionIndexedAnimationFactory() {
        this.animationFactoryImageScaleUtil = ::AnimationFactoryImageScaleUtil.getInstance_0();
        this.animationFactorySpriteScaleUtil = ::AnimationFactorySpriteScaleUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.scaleProperties = ::ScaleProperties.staticGet_instance();
        ;
    }
    

    function jinit_ImageCaptionIndexedAnimationFactory_11(captionImage, spriteMovieImage, soundInterface, frameWidth, frameHeight, captionDx, captionDy, dx, dy, time, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageCaptionIndexedAnimationFactory();
        if ((animationBehaviorFactory == ::AnimationBehaviorFactory.getInstance_0())) {
            ::ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
        this.captionImage = captionImage;
        this.spriteMovieImage = spriteMovieImage;
        this.frameWidth = frameWidth;
        this.frameHeight = frameHeight;
        this.captionDx = captionDx;
        this.captionDy = captionDy;
        this.dx = dx;
        this.dy = dy;
        this.time = time;
        this.soundInterface = soundInterface;
        this.animationBehaviorFactory = animationBehaviorFactory;
        return this;
    }
    

    function getInstance_1(instanceId) {
        local scaledImage = this.animationFactoryImageScaleUtil.createImage_5(this.captionImage, this.captionImage.getWidth_0(), this.captionImage.getHeight_0(), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        local animationInterface = ::ImageAnimation().jinit_ImageAnimation_2(scaledImage, this.animationBehaviorFactory.getOrCreateInstance_0());
        local sprite = this.animationFactorySpriteScaleUtil.createImage_5(this.spriteMovieImage, this.frameWidth, this.frameHeight, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        local movieIndexedAnimationInterface = ::SpriteIndexedAnimation().jinit_SpriteIndexedAnimation_4(sprite, this.spriteMovieImage, ::BasicColorUtil.getInstance_0().ZERO_ARRAY, this.animationBehaviorFactory.getOrCreateInstance_0());
        local player = this.soundInterface.getPlayerP_0();
        if ((player == null)) {
            throw ::Exception().jinit_Exception_1("Sound Was not Initialized");
        }
        return ::CaptionIndexedAnimation().jinit_CaptionIndexedAnimation_9(animationInterface, movieIndexedAnimationInterface, player, this.captionDx, this.captionDy, this.dx, this.dy, this.time, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
    

    function setInitialScale_1(scaleProperties) {
        this.scaleProperties = scaleProperties;
    }
}


