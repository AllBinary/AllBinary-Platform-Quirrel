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
// package org.allbinary.game.init

::BasicBuildGameInitializerFactory <- class(::JObject) {
    static jclassname = "BasicBuildGameInitializerFactory";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " GameInitializationInterfaceFactoryInterface ";
    static jclinitstate = [0, "BasicBuildGameInitializerFactory"];

    function initFields_BasicBuildGameInitializerFactory() {
    }

    function jinit_BasicBuildGameInitializerFactory_0() {
        if (::BasicBuildGameInitializerFactory.jclinitstate[0] != 3) ::jclinit(::BasicBuildGameInitializerFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicBuildGameInitializerFactory();
        return this;
    }
    function staticGet_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY() {
        if (::BasicBuildGameInitializerFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicBuildGameInitializerFactory);
            if (!("BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY" in ::jstatic)) {
                ::jstatic["BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY"] <- null;
                ::jstatic["BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY"] <- ::BasicBuildGameInitializerFactory().jinit_BasicBuildGameInitializerFactory_0();
            }
        }
        return ::jstatic["BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY"];
    }
    function staticSet_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(value) {
        if (::BasicBuildGameInitializerFactory.jclinitstate[0] != 3) ::jclinit(::BasicBuildGameInitializerFactory);
        ::jstatic["BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicBuildGameInitializerFactory, ["NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY"]);
    }
    

    function getInstance_0() {
        return ::BaseGameInitialization.staticGet_NULL_BASE_GAME_INITIALIZATION();
    }
}


