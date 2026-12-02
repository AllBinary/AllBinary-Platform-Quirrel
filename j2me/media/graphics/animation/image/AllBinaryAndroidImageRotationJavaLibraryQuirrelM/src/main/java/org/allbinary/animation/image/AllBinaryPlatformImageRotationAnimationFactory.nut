/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::AllBinaryPlatformImageRotationAnimationFactory <- class(::AllBinaryAndroidImageRotationAnimationFactory) {
    static jclassname = "AllBinaryPlatformImageRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_AllBinaryPlatformImageRotationAnimationFactory() {
    }
    

    function jinit_AllBinaryPlatformImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        ::AllBinaryAndroidImageRotationAnimationFactory.jinit_AllBinaryAndroidImageRotationAnimationFactory_6.call(this, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation);
        this.initFields_AllBinaryPlatformImageRotationAnimationFactory();
        return this;
    }
}


