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
// package org.allbinary.animation.image

::ImageAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "ImageAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_ImageAnimationFactory() {
    }
    

    function createFactory_1(image) {
        return ::ImageAnimationFactory().jinit_ImageAnimationFactory_6(image, image.getWidth_0(), image.getHeight_0(), 0, 0, ::AnimationBehaviorFactory.getInstance_0());
    }
    

    function jinit_ImageAnimationFactory_6(image, width, height, dx, dy, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, dx, dy, animationBehaviorFactory);
        this.initFields_ImageAnimationFactory();
        return this;
    }
    

    function getInstance_1(instanceId) {
        local scaledImage = this.animationFactoryImageScaleUtil.createImage_5(this.getImage_0(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        local openGLUtil = ::OpenGLUtil.getInstance_0();
        scaledImage = openGLUtil.addImage_1(scaledImage);
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            this.animationFactoryImageScaleUtil.processAdjust_1(this);
            return ::AdjustedImageAnimation().jinit_AdjustedImageAnimation_4(scaledImage, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::ImageAnimation().jinit_ImageAnimation_2(scaledImage, this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
}


