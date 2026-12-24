/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.unit

::DecalAnimationInterfaceFactory <- class(::JObject) {
    static jclassname = "DecalAnimationInterfaceFactory";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    static jclinitstate = [0, "DecalAnimationInterfaceFactory"];

    function initFields_DecalAnimationInterfaceFactory() {
    }

    function jinit_DecalAnimationInterfaceFactory_0() {
        if (::DecalAnimationInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::DecalAnimationInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DecalAnimationInterfaceFactory();
        return this;
    }
    function staticGet_instance() {
        if (::DecalAnimationInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::DecalAnimationInterfaceFactory);
            if (!("DecalAnimationInterfaceFactory.instance" in ::jstatic)) {
                ::jstatic["DecalAnimationInterfaceFactory.instance"] <- null;
                ::jstatic["DecalAnimationInterfaceFactory.instance"] <- ::DecalAnimationInterfaceFactory().jinit_DecalAnimationInterfaceFactory_0();
            }
        }
        return ::jstatic["DecalAnimationInterfaceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::DecalAnimationInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::DecalAnimationInterfaceFactory);
        ::jstatic["DecalAnimationInterfaceFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DecalAnimationInterfaceFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DecalAnimationInterfaceFactory.staticGet_instance();
    }
    

    function getAnimationFactory_2(basicGameResources, basicColor) {
        local animationInterfaceFactoryInterface = null;
        if ((basicColor == ::BasicColorFactory.getInstance_0().RED)) {
            animationInterfaceFactoryInterface = ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(basicGameResources.RESOURCE);
        } else {
            animationInterfaceFactoryInterface = ::NullRotationAnimationFactory.getFactoryInstance_0();
        }
        return animationInterfaceFactoryInterface;
    }
}


