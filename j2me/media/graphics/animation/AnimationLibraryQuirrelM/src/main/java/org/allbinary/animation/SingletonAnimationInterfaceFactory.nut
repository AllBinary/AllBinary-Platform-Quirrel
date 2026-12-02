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
// package org.allbinary.animation

::SingletonAnimationInterfaceFactory <- class(::JObject) {
    static jclassname = "SingletonAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ";
    animationInterface = null;

    function initFields_SingletonAnimationInterfaceFactory() {
        ;
    }
    

    function jinit_SingletonAnimationInterfaceFactory_1(animationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SingletonAnimationInterfaceFactory();
        this.animationInterface = animationInterface;
        return this;
    }
    

    function getInstance_1(instanceId) {
        return this.animationInterface;
    }
    

    function getInstanceAnimation_1(animationInterface) {
        return this.animationInterface;
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


