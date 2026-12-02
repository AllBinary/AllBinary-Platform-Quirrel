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

::ImageArraySingletonAnimationInterfaceFactory <- class(::SingletonAnimationInterfaceFactory) {
    static jclassname = "ImageArraySingletonAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_ImageArraySingletonAnimationInterfaceFactory() {
    }
    

    function jinit_ImageArraySingletonAnimationInterfaceFactory_1(imageArray) {
        ::SingletonAnimationInterfaceFactory.jinit_SingletonAnimationInterfaceFactory_1.call(this, ::ImageArrayAnimation().jinit_ImageArrayAnimation_2(imageArray, ::AnimationBehavior.getInstance_0()));
        this.initFields_ImageArraySingletonAnimationInterfaceFactory();
        return this;
    }
}


