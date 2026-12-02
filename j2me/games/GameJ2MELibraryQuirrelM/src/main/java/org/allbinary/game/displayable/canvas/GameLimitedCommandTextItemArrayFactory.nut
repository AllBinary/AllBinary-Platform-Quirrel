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
    commandTextItemArrayFactory = null;

    function initFields_GameLimitedCommandTextItemArrayFactory() {
        this.commandTextItemArrayFactory = ::CommandTextItemArrayFactory().jinit_CommandTextItemArrayFactory_1(::LimitCommandsVisitor().jinit_LimitCommandsVisitor_0());
    }

    function jinit_GameLimitedCommandTextItemArrayFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameLimitedCommandTextItemArrayFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("GameLimitedCommandTextItemArrayFactory.instance" in ::jstatic)) {
            ::jstatic["GameLimitedCommandTextItemArrayFactory.instance"] <- null;
            ::jstatic["GameLimitedCommandTextItemArrayFactory.instance"] <- ::GameLimitedCommandTextItemArrayFactory().jinit_GameLimitedCommandTextItemArrayFactory_0();
        }
        return ::jstatic["GameLimitedCommandTextItemArrayFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["GameLimitedCommandTextItemArrayFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::GameLimitedCommandTextItemArrayFactory.staticGet_instance();
    }
    

    function getCommandTextItemArrayFactory_0() {
        return this.commandTextItemArrayFactory;
    }
}


