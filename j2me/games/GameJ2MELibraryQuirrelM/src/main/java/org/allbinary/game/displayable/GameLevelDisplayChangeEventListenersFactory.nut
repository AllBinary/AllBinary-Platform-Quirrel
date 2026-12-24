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
// package org.allbinary.game.displayable

::GameLevelDisplayChangeEventListenersFactory <- class(::JObject) {
    static jclassname = "GameLevelDisplayChangeEventListenersFactory";
    static jpackage = "org.allbinary.game.displayable";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameLevelDisplayChangeEventListenersFactory"];
    list = null;

    function initFields_GameLevelDisplayChangeEventListenersFactory() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_GameLevelDisplayChangeEventListenersFactory_0() {
        if (::GameLevelDisplayChangeEventListenersFactory.jclinitstate[0] != 3) ::jclinit(::GameLevelDisplayChangeEventListenersFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameLevelDisplayChangeEventListenersFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GameLevelDisplayChangeEventListenersFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameLevelDisplayChangeEventListenersFactory);
            if (!("GameLevelDisplayChangeEventListenersFactory.instance" in ::jstatic)) {
                ::jstatic["GameLevelDisplayChangeEventListenersFactory.instance"] <- null;
                ::jstatic["GameLevelDisplayChangeEventListenersFactory.instance"] <- ::GameLevelDisplayChangeEventListenersFactory().jinit_GameLevelDisplayChangeEventListenersFactory_0();
            }
        }
        return ::jstatic["GameLevelDisplayChangeEventListenersFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameLevelDisplayChangeEventListenersFactory.jclinitstate[0] != 3) ::jclinit(::GameLevelDisplayChangeEventListenersFactory);
        ::jstatic["GameLevelDisplayChangeEventListenersFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameLevelDisplayChangeEventListenersFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameLevelDisplayChangeEventListenersFactory.staticGet_instance();
    }
    

    function add_1(displayChangeEventListener) {
        this.list.add_1(displayChangeEventListener);
        ::DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(displayChangeEventListener);
    }
    

    function clear_0() {
        local displayChangeEventHandler = ::DisplayChangeEventHandler.getInstance_0();
        local displayChangeEventListener = null;
        for (local index = this.list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            displayChangeEventListener = this.list.objectArray[index];
            displayChangeEventHandler.removeListener_1(displayChangeEventListener);
        }
        this.list.clear_0();
    }
}


