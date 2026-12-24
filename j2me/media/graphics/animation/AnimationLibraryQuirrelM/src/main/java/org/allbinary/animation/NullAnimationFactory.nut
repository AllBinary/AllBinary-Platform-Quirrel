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

::NullAnimationFactory <- class(::JObject) {
    static jclassname = "NullAnimationFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ";
    static jclinitstate = [0, "NullAnimationFactory"];
    NULL_ANIMATION = null;
    EMPTY_ARRAY = null;

    function initFields_NullAnimationFactory() {
        this.NULL_ANIMATION = ::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1().jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0();
        this.EMPTY_ARRAY = ::jnewarray(0, null);
    }
    function staticGet_NULL_NOT_FOR_USE_ANIMATION_FACTORY() {
        if (::NullAnimationFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullAnimationFactory);
            if (!("NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY" in ::jstatic)) {
                ::jstatic["NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY"] <- null;
                ::jstatic["NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY"] <- ::NullAnimationFactory().jinit_NullAnimationFactory_0();
            }
        }
        return ::jstatic["NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY"];
    }
    function staticSet_NULL_NOT_FOR_USE_ANIMATION_FACTORY(value) {
        if (::NullAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullAnimationFactory);
        ::jstatic["NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY"] <- value;
        return value;
    };
    function staticGet_NULL_ANIMATION_FACTORY() {
        if (::NullAnimationFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullAnimationFactory);
            if (!("NullAnimationFactory.NULL_ANIMATION_FACTORY" in ::jstatic)) {
                ::jstatic["NullAnimationFactory.NULL_ANIMATION_FACTORY"] <- null;
                ::jstatic["NullAnimationFactory.NULL_ANIMATION_FACTORY"] <- ::NullAnimationFactory().jinit_NullAnimationFactory_0();
            }
        }
        return ::jstatic["NullAnimationFactory.NULL_ANIMATION_FACTORY"];
    }
    function staticSet_NULL_ANIMATION_FACTORY(value) {
        if (::NullAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullAnimationFactory);
        ::jstatic["NullAnimationFactory.NULL_ANIMATION_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullAnimationFactory, ["NULL_NOT_FOR_USE_ANIMATION_FACTORY", "NULL_ANIMATION_FACTORY"]);
    }
    

    function jinit_NullAnimationFactory_0() {
        if (::NullAnimationFactory.jclinitstate[0] != 3) ::jclinit(::NullAnimationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullAnimationFactory();
        return this;
    }
    

    function getFactoryInstance_0() {
        return ::NullAnimationFactory.staticGet_NULL_ANIMATION_FACTORY();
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

::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 <- class(::Animation) {
    static jclassname = "NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";

    function initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1() {
    }
        

        function jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0() {
            ::Animation.jinit_Animation_0.call(this);
            this.initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1();
            return this;
        }
        

        function paintXY_3(graphics, x, y) {
        }
}


