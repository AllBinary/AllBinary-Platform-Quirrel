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
// package org.allbinary.animation.image

::AllBinaryFlickerAndroidImageRotationAnimationFactory <- class(::JObject) {
    static jclassname = "AllBinaryFlickerAndroidImageRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    image = null;
    angleIncrement = 0;
    animationBehaviorFactory = null;

    function initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory() {
        this.image = ::NullImage.staticGet_NULL_IMAGE();
        ;
        ;
    }
    

    function jinit_AllBinaryFlickerAndroidImageRotationAnimationFactory_5(image, width, height, angleIncrement, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory();
        this.setImage_1(image);
        this.angleIncrement = angleIncrement;
        this.animationBehaviorFactory = animationBehaviorFactory;
        return this;
    }
    

    function getInstance_1(instanceId) {
        local image = ::ImageCopyUtil.getInstance_0().createImage_1(this.getImage_0());
        return ::AllBinaryFlickerAndroidImageRotationAnimation().jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(this.getImage_0(), image, ::AngleInfo.getInstance_1(this.angleIncrement), ::AngleFactory.getInstance_0().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
    

    function getAngleIncrement_0() {
        return this.angleIncrement;
    }
    

    function setImage_1(image) {
        this.image = image;
    }
    

    function getImage_0() {
        return this.image;
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


