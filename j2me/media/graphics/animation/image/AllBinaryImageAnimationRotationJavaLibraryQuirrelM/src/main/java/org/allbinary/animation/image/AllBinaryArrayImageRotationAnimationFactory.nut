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

::AllBinaryArrayImageRotationAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "AllBinaryArrayImageRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    imageArray = null;
    angleIncrement = 0;

    function initFields_AllBinaryArrayImageRotationAnimationFactory() {
        this.imageArray = ::NullImage.staticGet_NULL_IMAGE_ARRAY();
        ;
    }
    

    function createFactory_3(image, dx, dy) {
        local arrayImageRotationAnimationFactory = ::AllBinaryArrayImageRotationAnimationFactory().jinit_AllBinaryArrayImageRotationAnimationFactory_5(image, image.getWidth_0(), image.getHeight_0(), ::jint(::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE) / ::GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()), ::AnimationBehaviorFactory.getInstance_0());
        arrayImageRotationAnimationFactory.initDXY_2(dx, dy);
        return arrayImageRotationAnimationFactory;
    }
    

    function createFactoryA_4(image, dx, dy, angleIncrement) {
        local arrayImageRotationAnimationFactory = ::AllBinaryArrayImageRotationAnimationFactory().jinit_AllBinaryArrayImageRotationAnimationFactory_5(image, image.getWidth_0(), image.getHeight_0(), angleIncrement, ::AnimationBehaviorFactory.getInstance_0());
        arrayImageRotationAnimationFactory.initDXY_2(dx, dy);
        return arrayImageRotationAnimationFactory;
    }
    

    function jinit_AllBinaryArrayImageRotationAnimationFactory_5(image, width, height, angleIncrement, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory);
        this.initFields_AllBinaryArrayImageRotationAnimationFactory();
        this.angleIncrement = angleIncrement;
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.setImageArray_1(::ImageToRotationImageArrayUtil.getInstance_0().generate_3(this.getImage_0(), this.getAngleIncrement_0(), ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE)));
    }
    

    function initDXY_2(dx, dy) {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        this.animationFactoryInitializationVisitor.originalDx = dx;
        this.animationFactoryInitializationVisitor.originalDy = dy;
    }
    

    function getInstance_1(instanceId) {
        local scaledImageArray = ::jnewarray(this.imageArray.len(), null);
        local size = scaledImageArray.len();
        local image = this.getImage_0();
        for (local index = 0; (index < size); index++) {
            scaledImageArray[index] = this.animationFactoryImageScaleUtil.createImage_5(image, image.getWidth_0(), image.getHeight_0(), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        }
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            this.animationFactoryImageScaleUtil.processAdjust_1(this);
            return ::AdjustedImageArrayRotationAnimation().jinit_AdjustedImageArrayRotationAnimation_6(scaledImageArray, ::AngleInfo.getInstance_1(::jshort(this.getAngleIncrement_0())), ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::ImageArrayRotationAnimation().jinit_ImageArrayRotationAnimation_4(scaledImageArray, ::AngleInfo.getInstance_1(::jshort(this.getAngleIncrement_0())), ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE), this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    

    function setImageArray_1(imageArray) {
        this.imageArray = imageArray;
    }
    

    function getAngleIncrement_0() {
        return this.angleIncrement;
    }
}


