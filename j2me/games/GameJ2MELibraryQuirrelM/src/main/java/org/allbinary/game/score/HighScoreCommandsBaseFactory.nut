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

::HighScoreCommandsBaseFactory <- class(::JObject) {
    static jclassname = "HighScoreCommandsBaseFactory";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    logUtil = null;
    HIGH_SCORE_COMMANDS = null;

    function initFields_HighScoreCommandsBaseFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_HighScoreCommandsBaseFactory_1(HIGH_SCORE_COMMANDS) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HighScoreCommandsBaseFactory();
        this.HIGH_SCORE_COMMANDS = HIGH_SCORE_COMMANDS;
        return this;
    }
    

    function isHighScoreCommand_1(command) {
        for (local index = ::jint(this.HIGH_SCORE_COMMANDS.len() - 1); (index >= 0); index--) {
            if ((command == this.HIGH_SCORE_COMMANDS[index])) {
                return true;
            }
        }
        return false;
    }
    

    function getIndex_1(command) {
        for (local index = ::jint(this.HIGH_SCORE_COMMANDS.len() - 1); (index >= 0); index--) {
            if ((command == this.HIGH_SCORE_COMMANDS[index])) {
                return index;
            }
        }
        throw ::Exception().jinit_Exception_1("No Such Command");
    }
}


