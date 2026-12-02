/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::HighScoresHelperBase <- class(::JObject) {
    static jclassname = "HighScoresHelperBase";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " HighScoresHelperBaseInterface ";
    logUtil = null;
    highScoresArrayP = null;

    function initFields_HighScoresHelperBase() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.highScoresArrayP = ::LastFetchHighScoresFactory.getInstance_0().highScoresArray;
    }

    function jinit_HighScoresHelperBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HighScoresHelperBase();
        return this;
    }
    

    function setHighScoresArray_1(highScoresArrayP) {
        if ((highScoresArrayP != null)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(commonStrings.START).appendint_1(highScoresArrayP.len()), "toString_0"), this, "setHighScoresArray");
        } else {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.START, this, "setHighScoresArray");
        }
        this.highScoresArrayP = highScoresArrayP;
    }
    

    function getNextHighScores_0() {
        return ::NullHighScoresSingletonFactory.getInstance_0();
    }
    

    function isAnyHighScores_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setSelectedHighScores_1(selectedHighScores) {
    }
    

    function getSelectedHighScores_0() {
        return ::NullHighScoresSingletonFactory.getInstance_0();
    }
    

    function getHighScoresArray_0() {
        return this.highScoresArrayP;
    }
    

    function selectHighScores_0() {
    }
}


