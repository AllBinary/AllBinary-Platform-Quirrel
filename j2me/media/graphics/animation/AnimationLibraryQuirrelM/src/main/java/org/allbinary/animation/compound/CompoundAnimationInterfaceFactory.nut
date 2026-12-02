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

::CompoundAnimationInterfaceFactory <- class(::JObject) {
    static jclassname = "CompoundAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    basicAnimationInterfaceFactoryInterfaceArrayP = null;
    animationBehaviorFactory = null;

    function initFields_CompoundAnimationInterfaceFactory() {
        ;
        ;
    }
    

    function jinit_CompoundAnimationInterfaceFactory_2(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CompoundAnimationInterfaceFactory();
        this.basicAnimationInterfaceFactoryInterfaceArrayP = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
        return this;
    }
    

    function getInstance_1(instanceId) {
        local size = this.basicAnimationInterfaceFactoryInterfaceArrayP.len();
        local animationInterfaceArray = this.createArray_1(size);
        for (local index = 0; (index < size); index++) {
            animationInterfaceArray[index] = this.basicAnimationInterfaceFactoryInterfaceArrayP[index].getInstance_1(instanceId);
        }
        return this.createAnimation_1(animationInterfaceArray);
    }
    

    function createArray_1(size) {
        return ::NullAnimationFactory.getFactoryInstance_0().EMPTY_ARRAY;
    }
    

    function createAnimation_1(animationInterfaceArray) {
        return ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
    }
    

    function getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return this.basicAnimationInterfaceFactoryInterfaceArrayP;
    }
    

    function setInitialScale_1(scaleProperties) {
        local size = this.basicAnimationInterfaceFactoryInterfaceArrayP.len();
        for (local index = 0; (index < size); index++) {
            this.basicAnimationInterfaceFactoryInterfaceArrayP[index].setInitialScale_1(scaleProperties);
        }
    }
}


