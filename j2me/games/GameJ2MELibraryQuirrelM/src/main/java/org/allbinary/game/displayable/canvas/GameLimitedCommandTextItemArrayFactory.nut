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
// package org.allbinary.game.displayable.canvas

::GameLimitedCommandTextItemArrayFactory <- class(::JObject) {
    static jclassname = "GameLimitedCommandTextItemArrayFactory";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameLimitedCommandTextItemArrayFactory"];
    commandTextItemArrayFactory = null;

    function initFields_GameLimitedCommandTextItemArrayFactory() {
        this.commandTextItemArrayFactory = ::CommandTextItemArrayFactory().jinit_CommandTextItemArrayFactory_1(::LimitCommandsVisitor().jinit_LimitCommandsVisitor_0());
    }

    function jinit_GameLimitedCommandTextItemArrayFactory_0() {
        if (::GameLimitedCommandTextItemArrayFactory.jclinitstate[0] != 3) ::jclinit(::GameLimitedCommandTextItemArrayFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameLimitedCommandTextItemArrayFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GameLimitedCommandTextItemArrayFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameLimitedCommandTextItemArrayFactory);
            if (!("GameLimitedCommandTextItemArrayFactory.instance" in ::jstatic)) {
                ::jstatic["GameLimitedCommandTextItemArrayFactory.instance"] <- null;
                ::jstatic["GameLimitedCommandTextItemArrayFactory.instance"] <- ::GameLimitedCommandTextItemArrayFactory().jinit_GameLimitedCommandTextItemArrayFactory_0();
            }
        }
        return ::jstatic["GameLimitedCommandTextItemArrayFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameLimitedCommandTextItemArrayFactory.jclinitstate[0] != 3) ::jclinit(::GameLimitedCommandTextItemArrayFactory);
        ::jstatic["GameLimitedCommandTextItemArrayFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameLimitedCommandTextItemArrayFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameLimitedCommandTextItemArrayFactory.staticGet_instance();
    }
    

    function getCommandTextItemArrayFactory_0() {
        return this.commandTextItemArrayFactory;
    }
}


