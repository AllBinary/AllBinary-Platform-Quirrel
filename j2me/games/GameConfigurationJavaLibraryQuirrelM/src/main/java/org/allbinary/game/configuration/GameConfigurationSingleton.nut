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
// package org.allbinary.game.configuration

::GameConfigurationSingleton <- class(::JObject) {
    static jclassname = "GameConfigurationSingleton";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameConfigurationSingleton"];
    list = null;
    hashtable = null;

    function initFields_GameConfigurationSingleton() {
        ;
        ;
    }
    function staticGet_SINGLETON() {
        if (::GameConfigurationSingleton.jclinitstate[0] != 3) {
            ::jclinit(::GameConfigurationSingleton);
            if (!("GameConfigurationSingleton.SINGLETON" in ::jstatic)) {
                ::jstatic["GameConfigurationSingleton.SINGLETON"] <- null;
                ::jstatic["GameConfigurationSingleton.SINGLETON"] <- ::GameConfigurationSingleton().jinit_GameConfigurationSingleton_0();
            }
        }
        return ::jstatic["GameConfigurationSingleton.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GameConfigurationSingleton.jclinitstate[0] != 3) ::jclinit(::GameConfigurationSingleton);
        ::jstatic["GameConfigurationSingleton.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameConfigurationSingleton, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::GameConfigurationSingleton.staticGet_SINGLETON();
    }
    

    function jinit_GameConfigurationSingleton_0() {
        if (::GameConfigurationSingleton.jclinitstate[0] != 3) ::jclinit(::GameConfigurationSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameConfigurationSingleton();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        return this;
    }
    

    function getInstanceByName_1(name) {
        return this.hashtable.get_1(name);
    }
    

    function getOptionsBasicArrayList_0() {
        return this.list;
    }
    

    function add_1(gameConfiguration) {
        this.list.add_1(gameConfiguration);
    }
    

    function getHashtable_0() {
        return this.hashtable;
    }
}


