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

::NullIndexedAnimationFactory <- class(::JObject) {
    static jclassname = "NullIndexedAnimationFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ";
    static jclinitstate = [0, "NullIndexedAnimationFactory"];
    NULL_ANIMATION = null;

    function initFields_NullIndexedAnimationFactory() {
        this.NULL_ANIMATION = ::NullIndexedAnimationInner().jinit_NullIndexedAnimationInner_0();
    }
    function staticGet_NULL_INDEXED_ANIMATION_ARRAY() {
        if (::NullIndexedAnimationFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullIndexedAnimationFactory);
            if (!("NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY" in ::jstatic)) {
                ::jstatic["NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY"] <- null;
                ::jstatic["NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY"];
    }
    function staticSet_NULL_INDEXED_ANIMATION_ARRAY(value) {
        if (::NullIndexedAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullIndexedAnimationFactory);
        ::jstatic["NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY"] <- value;
        return value;
    };
    function staticGet_NULL_INDEXED_ANIMATION_FACTORY() {
        if (::NullIndexedAnimationFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullIndexedAnimationFactory);
            if (!("NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY" in ::jstatic)) {
                ::jstatic["NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY"] <- null;
                ::jstatic["NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY"] <- ::NullIndexedAnimationFactory().jinit_NullIndexedAnimationFactory_0();
            }
        }
        return ::jstatic["NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY"];
    }
    function staticSet_NULL_INDEXED_ANIMATION_FACTORY(value) {
        if (::NullIndexedAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullIndexedAnimationFactory);
        ::jstatic["NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullIndexedAnimationFactory, ["NULL_INDEXED_ANIMATION_ARRAY", "NULL_INDEXED_ANIMATION_FACTORY"]);
    }
    

    function jinit_NullIndexedAnimationFactory_0() {
        if (::NullIndexedAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullIndexedAnimationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullIndexedAnimationFactory();
        return this;
    }
    

    function getFactoryInstance_0() {
        return ::NullIndexedAnimationFactory.staticGet_NULL_INDEXED_ANIMATION_FACTORY();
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


