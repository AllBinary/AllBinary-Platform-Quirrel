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

::NullSpecialAnimationFactory <- class(::JObject) {
    static jclassname = "NullSpecialAnimationFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ";
    static jclinitstate = [0, "NullSpecialAnimationFactory"];

    function initFields_NullSpecialAnimationFactory() {
    }
    function staticGet_NULL_SPECIAL_ANIMATION_FACTORY() {
        if (::NullSpecialAnimationFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullSpecialAnimationFactory);
            if (!("NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY" in ::jstatic)) {
                ::jstatic["NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY"] <- null;
                ::jstatic["NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY"] <- ::NullSpecialAnimationFactory().jinit_NullSpecialAnimationFactory_0();
            }
        }
        return ::jstatic["NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY"];
    }
    function staticSet_NULL_SPECIAL_ANIMATION_FACTORY(value) {
        if (::NullSpecialAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullSpecialAnimationFactory);
        ::jstatic["NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullSpecialAnimationFactory, ["NULL_SPECIAL_ANIMATION_FACTORY"]);
    }
    

    function jinit_NullSpecialAnimationFactory_0() {
        if (::NullSpecialAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullSpecialAnimationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullSpecialAnimationFactory();
        return this;
    }
    

    function getFactoryInstance_0() {
        return ::NullSpecialAnimationFactory.staticGet_NULL_SPECIAL_ANIMATION_FACTORY();
    }
    

    function getInstance_1(instanceId) {
        return ::SpecialAnimation.getInstance_0();
    }
    

    function getInstanceAnimation_1(animationInterface) {
        return ::SpecialAnimation.getInstance_0();
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


