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

::HighScoreCommandsFactory <- class(::HighScoreCommandsBaseFactory) {
    static jclassname = "HighScoreCommandsFactory";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";

    function initFields_HighScoreCommandsFactory() {
    }
    function staticGet_instance() {
        if (!("HighScoreCommandsFactory.instance" in ::jstatic)) {
            ::jstatic["HighScoreCommandsFactory.instance"] <- null;
            ::jstatic["HighScoreCommandsFactory.instance"] <- ::HighScoreCommandsFactory().jinit_HighScoreCommandsFactory_0();
        }
        return ::jstatic["HighScoreCommandsFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["HighScoreCommandsFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::HighScoreCommandsFactory.staticGet_instance();
    }
    

    function jinit_HighScoreCommandsFactory_0() {
        ::HighScoreCommandsBaseFactory.jinit_HighScoreCommandsBaseFactory_1.call(this, [::HighScoreCommands.getInstance_0().PERSONAL, ::HighScoreCommands.getInstance_0().WORLD]);
        this.initFields_HighScoreCommandsFactory();
        return this;
    }
}


