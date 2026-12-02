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

//TWB - Adjustments should be done in the resource creation and not at the animation level
::PooledImageArrayRotationAnimationFactory <- class(::JObject) {
    static jclassname = "PooledImageArrayRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    allBinaryImageRotationAnimationInfo = null;
    animationBehaviorFactory = null;

    function initFields_PooledImageArrayRotationAnimationFactory() {
        this.allBinaryImageRotationAnimationInfo = ::NullUtil.getInstance_0().NULL_OBJECT;
        ;
    }
    

    function createFactory_2(image, animationBehaviorFactory) {
        local totalAngle = ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE);
        local angleIncrement = (::jint(totalAngle / ::GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()));
        return ::PooledImageArrayRotationAnimationFactory().jinit_PooledImageArrayRotationAnimationFactory_7(image, image.getWidth_0(), image.getHeight_0(), ::jint(-((image.getWidth_0() >> (2 & 31)))), ::jint(-((image.getHeight_0() >> (2 & 31)))), angleIncrement, animationBehaviorFactory);
    }
    

    function createDXY_4(image, dx, dy, animationBehaviorFactory) {
        local totalAngle = ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE);
        local angleIncrement = (::jint(totalAngle / ::GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()));
        return ::PooledImageArrayRotationAnimationFactory().jinit_PooledImageArrayRotationAnimationFactory_7(image, image.getWidth_0(), image.getHeight_0(), dx, dy, angleIncrement, animationBehaviorFactory);
    }
    

    function jinit_PooledImageArrayRotationAnimationFactory_7(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PooledImageArrayRotationAnimationFactory();
        this.animationBehaviorFactory = animationBehaviorFactory;
        local totalAngle = ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE);
        local imageArray = ::ImageToRotationImageArrayUtil.getInstance_0().generate_3(image, angleIncrement, totalAngle);
        this.allBinaryImageRotationAnimationInfo = ::ImageArrayRotationAnimationInfo().jinit_ImageArrayRotationAnimationInfo_5(imageArray, angleIncrement, totalAngle, dx, dy);
        return this;
    }
    

    function getInstance_1(instanceId) {
        return ::AdjustedImageArrayRotationAnimation.createAdjustedImageArrayRotationAnimationInfo_2(this.allBinaryImageRotationAnimationInfo, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


