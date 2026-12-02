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

::AllBinaryJ2SEImageRotationAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "AllBinaryJ2SEImageRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    angleIncrementP = 0;
    resizeCanvasForRotation = false;

    function initFields_AllBinaryJ2SEImageRotationAnimationFactory() {
        ;
        ;
    }
    

    function createDXY_8(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        local imageRotationAnimationFactory = ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation);
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.dx = dx;
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.dy = dy;
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDx = dx;
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDy = dy;
        return imageRotationAnimationFactory;
    }
    

    function jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory);
        this.initFields_AllBinaryJ2SEImageRotationAnimationFactory();
        this.angleIncrementP = angleIncrement;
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
        local imageCopyUtil = ::ImageCopyUtil.getInstance_0();
        local canvasImage = this.getCanvasImage_0();
        local scaledImage = this.animationFactoryImageScaleUtil.createImage_5(canvasImage, this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        local openGLUtil = ::OpenGLUtil.getInstance_0();
        scaledImage = openGLUtil.addImage_1(scaledImage);
        local copyOfScaledImage = imageCopyUtil.createImageForRotation_1(scaledImage);
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            this.animationFactoryImageScaleUtil.processAdjust_1(this);
            return ::AllBinaryAdjustedJ2SEImageRotationAnimation().jinit_AllBinaryAdjustedJ2SEImageRotationAnimation_7(scaledImage, copyOfScaledImage, ::AngleInfo.getInstance_1(this.angleIncrementP), ::AngleFactory.getInstance_0().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::AllBinaryJ2SEImageRotationAnimation().jinit_AllBinaryJ2SEImageRotationAnimation_5(scaledImage, copyOfScaledImage, ::AngleInfo.getInstance_1(this.angleIncrementP), ::AngleFactory.getInstance_0().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    

    function getAngleIncrement_0() {
        return this.angleIncrementP;
    }
}


