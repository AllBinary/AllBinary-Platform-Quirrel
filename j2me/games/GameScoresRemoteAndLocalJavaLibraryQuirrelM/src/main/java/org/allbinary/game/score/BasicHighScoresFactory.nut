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

::BasicHighScoresFactory <- class(::HighScoresBase) {
    static jclassname = "BasicHighScoresFactory";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    logUtil = null;
    abeClientInformation = null;
    softwareInformation = null;
    highScoresArray = null;
    TOP = null;
    SCORES = null;
    PERSONAL_HIGH_SCORES = null;
    WORLD_TOP_SCORES = null;
    FETCH = null;

    function initFields_BasicHighScoresFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        this.highScoresArray = ::jnewarray(2, null);
        this.TOP = "Top";
        this.SCORES = "Scores";
        this.PERSONAL_HIGH_SCORES = "Personal Top Scores";
        this.WORLD_TOP_SCORES = "World Top Scores";
        this.FETCH = "fetchHighScores";
    }
    

    function jinit_BasicHighScoresFactory_2(abeClientInformation, softwareInformation) {
        ::HighScoresBase.jinit_HighScoresBase_0.call(this);
        this.initFields_BasicHighScoresFactory();
        this.abeClientInformation = abeClientInformation;
        this.softwareInformation = softwareInformation;
        return this;
    }
    

    function fetchHighScores_2(gameInfo, highScoresResultsListener) {
        this.logUtil.putF_3("Getting Remote/Local HighScores", this, this.FETCH);
        this.fetchHighScoresPreload_3(gameInfo, highScoresResultsListener, true);
    }
    

    function fetchHighScoresPreload_3(gameInfo, highScoresResultsListener, preload) {
        ::SecondaryThreadPool.getInstance_0().runTask_1((class(::ARunnable) {
            

            function run_0() {
                local logUtil = ::LogUtil.getInstance_0();
                try {
                    logUtil.putF_3(this.commonStrings.START, this, this.FETCH);
                    this.highScoresArray[0] = ::RecordStoreHighScores.getInstance_6(this.abeClientInformation, gameInfo, this.TOP, this.PERSONAL_HIGH_SCORES, this.SCORES, ::ScoreComparator().jinit_ScoreComparator_1(true));
                    local gameType = gameInfo.getGameType_0();
                    local gameTypeFactory = ::GameTypeFactory.getInstance_0();
                    local gameInfo2 = gameInfo;
                    if (((gameType == gameTypeFactory.SINGLE_PLAYER) || (gameType == gameTypeFactory.BOT))) {
                        gameInfo2 = ::BasicHighScoresGameInfoFactory.getInstance_0().SINGLE_PLAYER_SERVER;
                    } else if ((gameType == gameTypeFactory.MULTI_PLAYER)) {
                        gameInfo2 = ::BasicHighScoresGameInfoFactory.getInstance_0().MULTI_PLAYER_SERVER;
                    }
                    this.highScoresArray[1] = ::RemoteHighScores.getInstancePreload_7(this.abeClientInformation, this.softwareInformation, gameInfo2, this.WORLD_TOP_SCORES, this.SCORES, ::BooleanFactory.getInstance_0().FALSE, preload);
                    logUtil.putF_3(this.commonStrings.END, this, this.FETCH);
                    ::LastFetchHighScoresFactory.getInstance_0().highScoresArray = this.highScoresArray;
                    highScoresResultsListener.setHighScoresArray_1(this.highScoresArray);
                } catch (jcaught0v) {
                    local jcaught0 = ::jcatch(jcaught0v);
                    if (::jinstanceof(jcaught0, "Exception")) {
                        local e = jcaught0;
                    logUtil.put_4(this.commonStrings.EXCEPTION, this, this.FETCH, e);
                    } else {
                        throw jcaught0;
                    }
                }
            }
        })().jinit_ARunnable_0());
    }
    

    function createHighScoresHelper_0() {
        return ::HighScoresHelper2().jinit_HighScoresHelper2_0();
    }
    

    function loaded_1(index2) {
        if ((index2 >= 0)) {
            return true;
        }
        return false;
    }
}


