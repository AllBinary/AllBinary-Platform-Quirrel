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

::SimultaneousCompoundIndexAnimationInterfaceFactory <- class(::JObject) {
    static jclassname = "SimultaneousCompoundIndexAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    basicAnimationInterfaceFactoryInterfaceArray = null;
    animationBehaviorFactory = null;

    function initFields_SimultaneousCompoundIndexAnimationInterfaceFactory() {
        ;
        ;
    }
    

    function jinit_SimultaneousCompoundIndexAnimationInterfaceFactory_2(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SimultaneousCompoundIndexAnimationInterfaceFactory();
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
        return this;
    }
    

    function getInstance_1(instanceId) {
        local size = this.basicAnimationInterfaceFactoryInterfaceArray.len();
        local animationInterfaceArray = ::jnewarray(size, null);
        for (local index = 0; (index < size); index++) {
            animationInterfaceArray[index] = this.basicAnimationInterfaceFactoryInterfaceArray[index].getInstance_1(instanceId);
        }
        return this.getOrCreate_1(animationInterfaceArray);
    }
    

    function getOrCreate_1(animationInterfaceArray) {
        return ::SimultaneousCompoundIndexAnimation().jinit_SimultaneousCompoundIndexAnimation_2(animationInterfaceArray, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
    

    function getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return this.basicAnimationInterfaceFactoryInterfaceArray;
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


