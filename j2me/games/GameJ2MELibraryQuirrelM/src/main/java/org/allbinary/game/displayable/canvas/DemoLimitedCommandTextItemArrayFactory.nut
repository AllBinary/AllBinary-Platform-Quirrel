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

::DemoLimitedCommandTextItemArrayFactory <- class(::JObject) {
    static jclassname = "DemoLimitedCommandTextItemArrayFactory";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "DemoLimitedCommandTextItemArrayFactory"];
    commandTextItemArrayFactory = null;

    function initFields_DemoLimitedCommandTextItemArrayFactory() {
        this.commandTextItemArrayFactory = ::CommandTextItemArrayFactory().jinit_CommandTextItemArrayFactory_1(::LimitCommandsVisitor().jinit_LimitCommandsVisitor_0());
    }

    function jinit_DemoLimitedCommandTextItemArrayFactory_0() {
        if (::DemoLimitedCommandTextItemArrayFactory.jclinitstate[0] != 3) ::jclinit(::DemoLimitedCommandTextItemArrayFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DemoLimitedCommandTextItemArrayFactory();
        return this;
    }
    function staticGet_instance() {
        if (::DemoLimitedCommandTextItemArrayFactory.jclinitstate[0] != 3) {
            ::jclinit(::DemoLimitedCommandTextItemArrayFactory);
            if (!("DemoLimitedCommandTextItemArrayFactory.instance" in ::jstatic)) {
                ::jstatic["DemoLimitedCommandTextItemArrayFactory.instance"] <- null;
                ::jstatic["DemoLimitedCommandTextItemArrayFactory.instance"] <- ::DemoLimitedCommandTextItemArrayFactory().jinit_DemoLimitedCommandTextItemArrayFactory_0();
            }
        }
        return ::jstatic["DemoLimitedCommandTextItemArrayFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::DemoLimitedCommandTextItemArrayFactory.jclinitstate[0] != 3) ::jclinit(::DemoLimitedCommandTextItemArrayFactory);
        ::jstatic["DemoLimitedCommandTextItemArrayFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DemoLimitedCommandTextItemArrayFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DemoLimitedCommandTextItemArrayFactory.staticGet_instance();
    }
    

    function getCommandTextItemArrayFactory_0() {
        return this.commandTextItemArrayFactory;
    }
}


