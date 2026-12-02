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

::AllBinaryAndroidImageRotationAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "AllBinaryAndroidImageRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    angleIncrement = 0;
    resizeCanvasForRotation = false;

    function initFields_AllBinaryAndroidImageRotationAnimationFactory() {
        ;
        ;
    }
    

    function createFactory_4(image, width, height, animationBehaviorFactory) {
        return ::AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, ::jshort((::jint(::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE) / ::GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))), animationBehaviorFactory, false);
    }
    

    function createFactoryA_5(image, width, height, angleIncrement, animationBehaviorFactory) {
        return ::AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, false);
    }
    

    function createFactoryU_2(image, animationBehaviorFactory) {
        local androidImageRotationAnimationFactory = ::AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, image.getWidth_0(), image.getHeight_0(), ::jshort((::jint(::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE) / ::GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))), animationBehaviorFactory, false);
        androidImageRotationAnimationFactory.init_2(::jint(-((image.getWidth_0() >> (2 & 31)))), ::jint(-((image.getHeight_0() >> (2 & 31)))));
        return androidImageRotationAnimationFactory;
    }
    

    function createFactoryDXYU_4(image, dx, dy, animationBehaviorFactory) {
        local androidImageRotationAnimationFactory = ::AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, image.getWidth_0(), image.getHeight_0(), ::jshort((::jint(::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE) / ::GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))), animationBehaviorFactory, false);
        androidImageRotationAnimationFactory.init_2(dx, dy);
        return androidImageRotationAnimationFactory;
    }
    

    function createFactoryADXY_8(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        local androidImageRotationAnimationFactory = ::AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation);
        androidImageRotationAnimationFactory.init_2(dx, dy);
        return androidImageRotationAnimationFactory;
    }
    

    function init_2(dx, dy) {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        this.animationFactoryInitializationVisitor.originalDx = dx;
        this.animationFactoryInitializationVisitor.originalDy = dy;
    }
    

    function jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory);
        this.initFields_AllBinaryAndroidImageRotationAnimationFactory();
        this.angleIncrement = angleIncrement;
        this.resizeCanvasForRotation = resizeCanvasForRotation;
        return this;
    }
    

    function getCanvasImage_0() {
        local features = ::Features.getInstance_0();
        if ((this.resizeCanvasForRotation && !features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
            return ::ImageCopyUtil.getInstance_0().createImageScale_3(this.getImage_0(), ::jtofloat(1.44), false);
        } else {
            return this.getImage_0();
        }
    }
    

    function getInstance_1(instanceId) {
        local canvasImage = this.getCanvasImage_0();
        local scaledImage = this.animationFactoryImageScaleUtil.createImage_5(canvasImage, this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        local copyOfScaledImage = ::ImageCopyUtil.getInstance_0().createImage_1(scaledImage);
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            this.animationFactoryImageScaleUtil.processAdjust_1(this);
            return ::AllBinaryAdjustedAndroidImageRotationAnimation().jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7(scaledImage, copyOfScaledImage, ::AngleInfo.getInstance_1(this.angleIncrement), ::AngleFactory.getInstance_0().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::AllBinaryFlickerAndroidImageRotationAnimation().jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(scaledImage, copyOfScaledImage, ::AngleInfo.getInstance_1(this.angleIncrement), ::AngleFactory.getInstance_0().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
}


