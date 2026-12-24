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
// package org.allbinary.game.resource

::ResourceLoadingLevelFactory <- class(::JObject) {
    static jclassname = "ResourceLoadingLevelFactory";
    static jpackage = "org.allbinary.game.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "ResourceLoadingLevelFactory"];
    LOAD_EARLY = null;
    LOAD_TOUCH = null;
    LOAD_GAME = null;
    LEVEL = null;
    MAX_LEVEL = null;
    LOAD_ALL = null;
    RESOURCE_LOADING_LEVEL_ARRAY = null;

    function initFields_ResourceLoadingLevelFactory() {
        this.LOAD_EARLY = ::ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Load Early", ::Integer.staticGet_MAX_VALUE());
        this.LOAD_TOUCH = ::ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Load Touch", ::jint(::Integer.staticGet_MAX_VALUE() - 1));
        this.LOAD_GAME = ::ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Load Game", ::jint(::Integer.staticGet_MAX_VALUE() - 2));
        this.LEVEL = ::ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Level", ::jint(::Integer.staticGet_MAX_VALUE() - 99));
        this.MAX_LEVEL = ::ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Max Level", ::jint(::Integer.staticGet_MAX_VALUE() - 100));
        this.LOAD_ALL = ::ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Load All", ::jint(-1));
        this.RESOURCE_LOADING_LEVEL_ARRAY = [this.LOAD_ALL, this.MAX_LEVEL, this.LEVEL, this.LOAD_GAME, this.LOAD_TOUCH, this.LOAD_EARLY];
    }

    function jinit_ResourceLoadingLevelFactory_0() {
        if (::ResourceLoadingLevelFactory.jclinitstate[0] != 3) ::jclinit(::ResourceLoadingLevelFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ResourceLoadingLevelFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ResourceLoadingLevelFactory.jclinitstate[0] != 3) {
            ::jclinit(::ResourceLoadingLevelFactory);
            if (!("ResourceLoadingLevelFactory.instance" in ::jstatic)) {
                ::jstatic["ResourceLoadingLevelFactory.instance"] <- null;
                ::jstatic["ResourceLoadingLevelFactory.instance"] <- ::ResourceLoadingLevelFactory().jinit_ResourceLoadingLevelFactory_0();
            }
        }
        return ::jstatic["ResourceLoadingLevelFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ResourceLoadingLevelFactory.jclinitstate[0] != 3) ::jclinit(::ResourceLoadingLevelFactory);
        ::jstatic["ResourceLoadingLevelFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ResourceLoadingLevelFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ResourceLoadingLevelFactory.staticGet_instance();
    }
    

    function getLevelString_1(level) {
        for (local index = 0; (index < this.RESOURCE_LOADING_LEVEL_ARRAY.len()); index++) {
            if ((level == this.RESOURCE_LOADING_LEVEL_ARRAY[index].getLevel_0())) {
                return ::jcall(this.RESOURCE_LOADING_LEVEL_ARRAY[index], "getName_0");
            }
        }
        return ::Integer.toString_1(level);
    }
}


