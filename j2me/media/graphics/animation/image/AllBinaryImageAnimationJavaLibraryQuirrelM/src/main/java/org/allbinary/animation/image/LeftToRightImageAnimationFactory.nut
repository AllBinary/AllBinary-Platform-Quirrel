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

::LeftToRightImageAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "LeftToRightImageAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_LeftToRightImageAnimationFactory() {
    }
    

    function jinit_LeftToRightImageAnimationFactory_5(image, sequenceArray, dx, dy, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, sequenceArray, image.getWidth_0(), image.getHeight_0(), dx, dy, animationBehaviorFactory);
        this.initFields_LeftToRightImageAnimationFactory();
        return this;
    }
    

    function getInstance_1(instanceId) {
        local scaledImage = this.animationFactoryImageScaleUtil.createImage_5(this.getImage_0(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            this.animationFactoryImageScaleUtil.processAdjust_1(this);
            return ::AdjustedLeftToRightImageAnimation().jinit_AdjustedLeftToRightImageAnimation_5(scaledImage, this.getSequenceArray_0(), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::LeftToRightImageAnimation().jinit_LeftToRightImageAnimation_3(scaledImage, this.getSequenceArray_0(), this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
}


