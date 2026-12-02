// Generated Code Do Not Modify
// package org.allbinary.game.score

::BasicHighScoresFactory <- class(::HighScoresBase) {
    static jclassname = "BasicHighScoresFactory";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    logUtil = null;
    abeClientInformation = null;
    highScoresArray = null;
    TOP = null;
    SCORES = null;
    PERSONAL_HIGH_SCORES = null;
    FETCH = null;

    function initFields_BasicHighScoresFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.highScoresArray = ::jnewarray(1, null);
        this.TOP = "Top";
        this.SCORES = "Scores";
        this.PERSONAL_HIGH_SCORES = "Personal Top Scores";
        this.FETCH = "fetchHighScores";
    }
    

    function jinit_BasicHighScoresFactory_2(abeClientInformation, softwareInformation) {
        ::HighScoresBase.jinit_HighScoresBase_0.call(this);
        this.initFields_BasicHighScoresFactory();
        this.abeClientInformation = abeClientInformation;
        return this;
    }
    

    function fetchHighScores_2(gameInfo, highScoresResultsListener) {
        this.logUtil.putF_3("Getting Local HighScores", this, this.FETCH);
        this.fetchHighScoresPreload_3(gameInfo, highScoresResultsListener, true);
    }
    

    function fetchHighScoresPreload_3(gameInfo, highScoresResultsListener, preload) {
        try {
            this.highScoresArray[0] = ::RecordStoreHighScores.getInstance_6(this.abeClientInformation, gameInfo, this.TOP, this.PERSONAL_HIGH_SCORES, this.SCORES, ::ScoreComparator().jinit_ScoreComparator_1(true));
            highScoresResultsListener.setHighScoresArray_1(this.highScoresArray);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.FETCH, e);
            } else {
                throw jcaught0;
            }
        }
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


