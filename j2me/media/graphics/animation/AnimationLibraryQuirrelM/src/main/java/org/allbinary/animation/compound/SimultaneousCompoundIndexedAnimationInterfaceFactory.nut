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
// package org.allbinary.animation.compound

::SimultaneousCompoundIndexedAnimationInterfaceFactory <- class(::CompoundAnimationInterfaceFactory) {
    static jclassname = "SimultaneousCompoundIndexedAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " ";

    function initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory() {
    }
    

    function jinit_SimultaneousCompoundIndexedAnimationInterfaceFactory_2(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        ::CompoundAnimationInterfaceFactory.jinit_CompoundAnimationInterfaceFactory_2.call(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        this.initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory();
        return this;
    }
    

    function createArray_1(size) {
        return ::jnewarray(size, null);
    }
    

    function createAnimation_1(animationArray) {
        return ::SimultaneousCompoundIndexedAnimation().jinit_SimultaneousCompoundIndexedAnimation_2(animationArray, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
}


