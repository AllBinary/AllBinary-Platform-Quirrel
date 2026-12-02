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

::ImageAnimationSingletonInterfaceFactory <- class(::SingletonAnimationInterfaceFactory) {
    static jclassname = "ImageAnimationSingletonInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_ImageAnimationSingletonInterfaceFactory() {
    }
    

    function jinit_ImageAnimationSingletonInterfaceFactory_3(animationInterface, width, height) {
        ::SingletonAnimationInterfaceFactory.jinit_SingletonAnimationInterfaceFactory_1.call(this, ::ImageAnimation().jinit_ImageAnimation_2(::AnimationFrameToImageUtil.getInstance_0().getInstanceWH_3(width, height, animationInterface), ::AnimationBehavior.getInstance_0()));
        this.initFields_ImageAnimationSingletonInterfaceFactory();
        return this;
    }
}


