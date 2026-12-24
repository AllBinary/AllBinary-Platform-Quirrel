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
// package org.allbinary.graphics.displayable.command

::MyCommandsFactory <- class(::JObject) {
    static jclassname = "MyCommandsFactory";
    static jpackage = "org.allbinary.graphics.displayable.command";
    static jinterfaces = " ";
    static jclinitstate = [0, "MyCommandsFactory"];
    NO_COMMAND = null;
    GAUGE_CHANGE = null;
    SET_DISPLAYABLE = null;
    PAUSE_COMMAND = null;
    RESUME_COMMAND = null;

    function initFields_MyCommandsFactory() {
        this.NO_COMMAND = ::Command().jinit_Command_4(::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::jint(-1), ::jint(-1));
        this.GAUGE_CHANGE = ::Command().jinit_Command_4("GAUGE_CHANGE", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_ITEM(), 1);
        this.SET_DISPLAYABLE = ::Command().jinit_Command_4("Display", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 2);
        this.PAUSE_COMMAND = ::Command().jinit_Command_4("Pause", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 0);
        this.RESUME_COMMAND = ::Command().jinit_Command_4("Resume", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 0);
    }
    function staticGet_instance() {
        if (::MyCommandsFactory.jclinitstate[0] != 3) {
            ::jclinit(::MyCommandsFactory);
            if (!("MyCommandsFactory.instance" in ::jstatic)) {
                ::jstatic["MyCommandsFactory.instance"] <- null;
                ::jstatic["MyCommandsFactory.instance"] <- ::MyCommandsFactory().jinit_MyCommandsFactory_0();
            }
        }
        return ::jstatic["MyCommandsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::MyCommandsFactory.jclinitstate[0] != 3) ::jclinit(::MyCommandsFactory);
        ::jstatic["MyCommandsFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MyCommandsFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MyCommandsFactory.staticGet_instance();
    }
    

    function jinit_MyCommandsFactory_0() {
        if (::MyCommandsFactory.jclinitstate[0] != 3) ::jclinit(::MyCommandsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MyCommandsFactory();
        return this;
    }
}


