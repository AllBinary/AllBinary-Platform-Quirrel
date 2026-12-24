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
// package org.allbinary.game.score

::HighScoreCommands <- class(::JObject) {
    static jclassname = "HighScoreCommands";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    static jclinitstate = [0, "HighScoreCommands"];
    DISPLAY = null;
    PERSONAL = null;
    WORLD = null;

    function initFields_HighScoreCommands() {
        this.DISPLAY = ::Command().jinit_Command_4("Scores", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.PERSONAL = ::Command().jinit_Command_4("Personal", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.WORLD = ::Command().jinit_Command_4("World", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
    }

    function jinit_HighScoreCommands_0() {
        if (::HighScoreCommands.jclinitstate[0] != 3) ::jclinit(::HighScoreCommands);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HighScoreCommands();
        return this;
    }
    function staticGet_instance() {
        if (::HighScoreCommands.jclinitstate[0] != 3) {
            ::jclinit(::HighScoreCommands);
            if (!("HighScoreCommands.instance" in ::jstatic)) {
                ::jstatic["HighScoreCommands.instance"] <- null;
                ::jstatic["HighScoreCommands.instance"] <- ::HighScoreCommands().jinit_HighScoreCommands_0();
            }
        }
        return ::jstatic["HighScoreCommands.instance"];
    }
    function staticSet_instance(value) {
        if (::HighScoreCommands.jclinitstate[0] != 3) ::jclinit(::HighScoreCommands);
        ::jstatic["HighScoreCommands.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HighScoreCommands, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HighScoreCommands.staticGet_instance();
    }
}


