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
// package org.allbinary.game.commands

::GameCommandsFactory <- class(::JObject) {
    static jclassname = "GameCommandsFactory";
    static jpackage = "org.allbinary.game.commands";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameCommandsFactory"];
    TOGGLE_FULLSCREEN = null;
    TOGGLE_KEYBOARD = null;
    SET_MENU_DISPLAYABLE = null;
    APPLICATION_UPDATE = null;
    DISPLAY_ABOUT = null;
    OPEN_WEB_URL = null;
    CLOSE_OPTIONS = null;
    DISPLAY_OPTIONS = null;
    START_TRACE = null;
    STOP_TRACE = null;
    DEFAULT_OPTIONS = null;
    SHOW_GAME_CANVAS = null;
    CLOSE_AND_SHOW_GAME_CANVAS = null;
    QUIT_COMMAND = null;
    RESTART_COMMAND = null;
    DISPLAY_SAVE_FORM = null;
    SAVE = null;
    DISPLAY_LOAD_FORM = null;
    LOAD_FILE = null;
    DELETE_FILE = null;
    EXIT_COMMAND = null;
    EXIT_WITHOUT_PROGRESS_COMMAND = null;
    START_COMMAND = null;
    CONTINUE_COMMAND = null;
    SELECT_COMMAND = null;
    FEATURE_UPDATE = null;
    BUY_COMMAND = null;

    function initFields_GameCommandsFactory() {
        this.TOGGLE_FULLSCREEN = ::Command().jinit_Command_4("Toggle FullScreen", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.TOGGLE_KEYBOARD = ::Command().jinit_Command_4("Keyboard", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.SET_MENU_DISPLAYABLE = ::Command().jinit_Command_4("Set Menu Displayable", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.APPLICATION_UPDATE = ::Command().jinit_Command_4(::CommonStrings.getInstance_0().UPDATE, ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.DISPLAY_ABOUT = ::Command().jinit_Command_4(::CanvasStrings.getInstance_0().ABOUT, ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 2);
        this.OPEN_WEB_URL = ::Command().jinit_Command_4("Open Web URL", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 2);
        this.CLOSE_OPTIONS = ::Command().jinit_Command_4("Back", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.DISPLAY_OPTIONS = ::Command().jinit_Command_4(::CanvasStrings.getInstance_0().OPTIONS, ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 2);
        this.START_TRACE = ::Command().jinit_Command_4("Start Trace", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.STOP_TRACE = ::Command().jinit_Command_4("Stop Trace", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.DEFAULT_OPTIONS = ::Command().jinit_Command_4("Default", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.SHOW_GAME_CANVAS = ::Command().jinit_Command_4("Back to Game", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.CLOSE_AND_SHOW_GAME_CANVAS = ::Command().jinit_Command_4("Back", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.QUIT_COMMAND = ::Command().jinit_Command_4("Quit", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_STOP(), 1);
        this.RESTART_COMMAND = ::Command().jinit_Command_4("Restart", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 0);
        this.DISPLAY_SAVE_FORM = ::Command().jinit_Command_4("Save To", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 3);
        this.SAVE = ::Command().jinit_Command_4("Save", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 3);
        this.DISPLAY_LOAD_FORM = ::Command().jinit_Command_4("Load", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 3);
        this.LOAD_FILE = ::Command().jinit_Command_4("Load File", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 3);
        this.DELETE_FILE = ::Command().jinit_Command_4("Delete File", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.EXIT_COMMAND = ::Command().jinit_Command_4("Exit", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_EXIT(), 2);
        this.EXIT_WITHOUT_PROGRESS_COMMAND = ::Command().jinit_Command_4("Exit Without Progress", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_EXIT(), 2);
        this.START_COMMAND = ::Command().jinit_Command_4(::CommonStrings.getInstance_0().START, ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.CONTINUE_COMMAND = ::Command().jinit_Command_4("Continue", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.SELECT_COMMAND = ::Command().jinit_Command_4("Select", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.FEATURE_UPDATE = ::Command().jinit_Command_4("Feature Update", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.BUY_COMMAND = ::Command().jinit_Command_4("BUY", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
    }
    function staticGet_instance() {
        if (::GameCommandsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameCommandsFactory);
            if (!("GameCommandsFactory.instance" in ::jstatic)) {
                ::jstatic["GameCommandsFactory.instance"] <- null;
                ::jstatic["GameCommandsFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GameCommandsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameCommandsFactory.jclinitstate[0] != 3) ::jclinit(::GameCommandsFactory);
        ::jstatic["GameCommandsFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameCommandsFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GameCommandsFactory.jclinitstate[0] != 3) ::jclinit(::GameCommandsFactory);
        if ((::GameCommandsFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GameCommandsFactory.staticSet_instance(::GameCommandsFactory().jinit_GameCommandsFactory_0());
        }
        return ::GameCommandsFactory.staticGet_instance();
    }
    

    function jinit_GameCommandsFactory_0() {
        if (::GameCommandsFactory.jclinitstate[0] != 3) ::jclinit(::GameCommandsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameCommandsFactory();
        return this;
    }
}


