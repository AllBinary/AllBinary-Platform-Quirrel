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
// package org.allbinary.game.score.displayable

::HighScoreUtil <- class(::JObject) {
    static jclassname = "HighScoreUtil";
    static jpackage = "org.allbinary.game.score.displayable";
    static jinterfaces = " HighScoresResultsListener ";
    static jclinitstate = [0, "HighScoreUtil"];
    logUtil = null;
    commonStrings = null;
    highScoresFactoryInterface = null;
    highScoresArray = null;
    highScore = null;
    abeClientInformation = null;
    gameInfo = null;
    highScoresHelper = null;
    firstTime = false;

    function initFields_HighScoreUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        this.firstTime = true;
    }
    function staticGet_SUBMIT_TEXTBOX_COMMAND() {
        if (::HighScoreUtil.jclinitstate[0] != 3) {
            ::jclinit(::HighScoreUtil);
            if (!("HighScoreUtil.SUBMIT_TEXTBOX_COMMAND" in ::jstatic)) {
                ::jstatic["HighScoreUtil.SUBMIT_TEXTBOX_COMMAND"] <- null;
                ::jstatic["HighScoreUtil.SUBMIT_TEXTBOX_COMMAND"] <- ::Command().jinit_Command_4("Submit", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
            }
        }
        return ::jstatic["HighScoreUtil.SUBMIT_TEXTBOX_COMMAND"];
    }
    function staticSet_SUBMIT_TEXTBOX_COMMAND(value) {
        if (::HighScoreUtil.jclinitstate[0] != 3) ::jclinit(::HighScoreUtil);
        ::jstatic["HighScoreUtil.SUBMIT_TEXTBOX_COMMAND"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HighScoreUtil, ["SUBMIT_TEXTBOX_COMMAND"]);
    }
    

    function jinit_HighScoreUtil_7(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore) {
        if (::HighScoreUtil.jclinitstate[0] != 3) ::jclinit(::HighScoreUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HighScoreUtil();
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresHelper = highScoresHelper;
        this.highScoresArray = this.highScoresHelper.getHighScoresArray_0();
        this.highScore = highScore;
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
        return this;
    }
    

    function setHighScoresArray_1(highScoresArray) {
        this.highScoresArray = highScoresArray;
        this.firstTime = false;
        this.saveHighScore_0();
    }
    

    function update_1(name) {
        ::HighScoreNamePersistanceSingleton.getInstance_0().save_3(this.abeClientInformation, this.gameInfo, name);
        this.highScore.setName_1(name);
    }
    

    function saveHighScore_0() {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.highScore)), "toString_0"), this, "saveHighScore");
        local size = this.highScoresArray.len();
        if ((this.firstTime && (size == 0))) {
            this.logUtil.putF_3("Games canvas did not give us any HighScores", this, "saveHighScore");
            this.highScoresFactoryInterface.fetchHighScores_2(this.gameInfo, this);
            return;
        }
        local highScores = null;
        local highScoresAsString = null;
        for (local index = 0; (index < size); index++) {
            highScores = this.highScoresArray[index];
            highScores.addHighScore_1(this.highScore);
            highScoresAsString = ::jcall(highScores, "toString_0");
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Added/Adding Score: ").append_1(highScoresAsString), "toString_0"), this, "saveHighScore");
        }
        this.highScoresHelper.setHighScoresArray_1(this.highScoresArray);
    }
    

    function submit_1(myCanvas) {
        local commandListener = myCanvas.getCustomCommandListener_0();
        commandListener.commandAction_2(::HighScoreUtil.staticGet_SUBMIT_TEXTBOX_COMMAND(), myCanvas);
    }
}


