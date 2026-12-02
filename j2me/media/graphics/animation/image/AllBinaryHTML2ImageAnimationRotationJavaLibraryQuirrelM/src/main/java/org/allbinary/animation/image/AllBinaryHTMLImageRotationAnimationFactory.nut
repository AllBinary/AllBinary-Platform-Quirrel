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

::AllBinaryHTMLImageRotationAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "AllBinaryHTMLImageRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    angleIncrement = 0;

    function initFields_AllBinaryHTMLImageRotationAnimationFactory() {
        ;
    }
    

    function createFactoryADXY_7(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory) {
        local htmlImageRotationAnimationFactory = ::AllBinaryHTMLImageRotationAnimationFactory().jinit_AllBinaryHTMLImageRotationAnimationFactory_5(image, width, height, angleIncrement, animationBehaviorFactory);
        htmlImageRotationAnimationFactory.init_2(dx, dy);
        return htmlImageRotationAnimationFactory;
    }
    

    function jinit_AllBinaryHTMLImageRotationAnimationFactory_5(image, width, height, angleIncrement, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory);
        this.initFields_AllBinaryHTMLImageRotationAnimationFactory();
        this.angleIncrement = angleIncrement;
        return this;
    }
    

    function init_2(dx, dy) {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        this.animationFactoryInitializationVisitor.originalDx = dx;
        this.animationFactoryInitializationVisitor.originalDy = dy;
    }
    

    function getInstance_1(instanceId) {
        local scaledImage = this.animationFactoryImageScaleUtil.createImage_5(this.getImage_0(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        local copyOfScaledImage = ::ImageCopyUtil.getInstance_0().createImage_1(scaledImage);
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            this.animationFactoryImageScaleUtil.processAdjust_1(this);
            return ::AllBinaryAdjustedHTMLImageRotationAnimation().jinit_AllBinaryAdjustedHTMLImageRotationAnimation_7(scaledImage, copyOfScaledImage, ::AngleInfo.getInstance_1(this.getAngleIncrement_0()), ::AngleFactory.getInstance_0().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::AllBinaryHTMLImageRotationAnimation().jinit_AllBinaryHTMLImageRotationAnimation_5(scaledImage, copyOfScaledImage, ::AngleInfo.getInstance_1(this.angleIncrement), ::AngleFactory.getInstance_0().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    

    function getAngleIncrement_0() {
        return this.angleIncrement;
    }
}


