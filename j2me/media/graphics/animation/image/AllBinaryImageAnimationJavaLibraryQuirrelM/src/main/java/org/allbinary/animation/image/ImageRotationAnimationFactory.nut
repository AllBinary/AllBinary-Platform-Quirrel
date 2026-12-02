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

::ImageRotationAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "ImageRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    angleIncrement = 0;

    function initFields_ImageRotationAnimationFactory() {
        ;
    }
    

    function jinit_ImageRotationAnimationFactory_7(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory);
        this.initFields_ImageRotationAnimationFactory();
        this.angleIncrement = angleIncrement;
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        return this;
    }
    

    function getInstance_1(instanceId) {
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            this.animationFactoryImageScaleUtil.processAdjust_1(this);
            return ::AdjustedImageBaseRotationAnimation().jinit_AdjustedImageBaseRotationAnimation_6(this.getImage_0(), ::AngleInfo.getInstance_1(this.angleIncrement), ::AngleFactory.getInstance_0().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::ImageBaseRotationAnimation().jinit_ImageBaseRotationAnimation_4(this.getImage_0(), ::AngleInfo.getInstance_1(this.angleIncrement), ::AngleFactory.getInstance_0().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    

    function getAngleIncrementP_0() {
        return this.angleIncrement;
    }
}


