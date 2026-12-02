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

::SimultaneousCompoundRotationAnimationInterfaceFactory <- class(::CompoundAnimationInterfaceFactory) {
    static jclassname = "SimultaneousCompoundRotationAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " ";

    function initFields_SimultaneousCompoundRotationAnimationInterfaceFactory() {
    }
    

    function jinit_SimultaneousCompoundRotationAnimationInterfaceFactory_2(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        ::CompoundAnimationInterfaceFactory.jinit_CompoundAnimationInterfaceFactory_2.call(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        this.initFields_SimultaneousCompoundRotationAnimationInterfaceFactory();
        if ((animationBehaviorFactory == ::AnimationBehaviorFactory.getInstance_0())) {
            ::ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
        return this;
    }
    

    function createArray_1(size) {
        return ::jnewarray(size, null);
    }
    

    function createAnimation_1(animationInterfaceArray) {
        return ::SimultaneousCompoundRotationAnimation().jinit_SimultaneousCompoundRotationAnimation_2(animationInterfaceArray, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
}


