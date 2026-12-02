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

::HighScoresBase <- class(::JObject) {
    static jclassname = "HighScoresBase";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " HighScoresFactoryInterface ";
    commonStrings = null;

    function initFields_HighScoresBase() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_HighScoresBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HighScoresBase();
        return this;
    }
    

    function fetchHighScores_2(gameInfo, highScoresResultsListener) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function fetchHighScoresPreload_3(gameInfo, highScoresResultsListener, preload) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function createHighScoresHelper_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


