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

::NullRotationAnimationFactory <- class(::JObject) {
    static jclassname = "NullRotationAnimationFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ";
    static jclinitstate = [0, "NullRotationAnimationFactory"];
    NULL_ROTATION_ANIMATION_ARRAY = null;
    NULL_ANIMATION = null;

    function initFields_NullRotationAnimationFactory() {
        this.NULL_ROTATION_ANIMATION_ARRAY = ::jnewarray(0, null);
        this.NULL_ANIMATION = ::NullRotationAnimation2().jinit_NullRotationAnimation2_0();
    }
    function staticGet_NULL_ROTATION_ANIMATION_FACTORY() {
        if (::NullRotationAnimationFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullRotationAnimationFactory);
            if (!("NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY" in ::jstatic)) {
                ::jstatic["NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY"] <- null;
                ::jstatic["NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY"] <- ::NullRotationAnimationFactory().jinit_NullRotationAnimationFactory_0();
            }
        }
        return ::jstatic["NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY"];
    }
    function staticSet_NULL_ROTATION_ANIMATION_FACTORY(value) {
        if (::NullRotationAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullRotationAnimationFactory);
        ::jstatic["NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullRotationAnimationFactory, ["NULL_ROTATION_ANIMATION_FACTORY"]);
    }
    

    function jinit_NullRotationAnimationFactory_0() {
        if (::NullRotationAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullRotationAnimationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullRotationAnimationFactory();
        return this;
    }
    

    function getFactoryInstance_0() {
        return ::NullRotationAnimationFactory.staticGet_NULL_ROTATION_ANIMATION_FACTORY();
    }
    

    function getInstance_1(instanceId) {
        return this.NULL_ANIMATION;
    }
    

    function getInstanceAnimation_1(animationInterface) {
        return this.NULL_ANIMATION;
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


