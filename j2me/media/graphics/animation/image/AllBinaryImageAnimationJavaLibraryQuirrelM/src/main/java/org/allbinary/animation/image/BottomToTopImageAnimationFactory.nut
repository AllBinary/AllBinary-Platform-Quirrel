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

::BottomToTopImageAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "BottomToTopImageAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_BottomToTopImageAnimationFactory() {
    }
    

    function jinit_BottomToTopImageAnimationFactory_2(image, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), image.getWidth_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
        this.initFields_BottomToTopImageAnimationFactory();
        return this;
    }
    

    function getInstance_1(instanceId) {
        local scaledImage = this.animationFactoryImageScaleUtil.createImage_5(this.getImage_0(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        return ::BottomToTopImageAnimation().jinit_BottomToTopImageAnimation_2(scaledImage, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
}


