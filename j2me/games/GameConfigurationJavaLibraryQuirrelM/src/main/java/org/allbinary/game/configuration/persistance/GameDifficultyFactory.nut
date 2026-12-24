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
// package org.allbinary.game.configuration.persistance

::GameDifficultyFactory <- class(::JObject) {
    static jclassname = "GameDifficultyFactory";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameDifficultyFactory"];
    level = 0;

    function initFields_GameDifficultyFactory() {
        this.level = 0;
    }

    function jinit_GameDifficultyFactory_0() {
        if (::GameDifficultyFactory.jclinitstate[0] != 3) ::jclinit(::GameDifficultyFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameDifficultyFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GameDifficultyFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameDifficultyFactory);
            if (!("GameDifficultyFactory.instance" in ::jstatic)) {
                ::jstatic["GameDifficultyFactory.instance"] <- null;
                ::jstatic["GameDifficultyFactory.instance"] <- ::GameDifficultyFactory().jinit_GameDifficultyFactory_0();
            }
        }
        return ::jstatic["GameDifficultyFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameDifficultyFactory.jclinitstate[0] != 3) ::jclinit(::GameDifficultyFactory);
        ::jstatic["GameDifficultyFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameDifficultyFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameDifficultyFactory.staticGet_instance();
    }
    

    function setLevel_1(level) {
        this.level = level;
    }
    

    function getLevel_0() {
        return this.level;
    }
}


