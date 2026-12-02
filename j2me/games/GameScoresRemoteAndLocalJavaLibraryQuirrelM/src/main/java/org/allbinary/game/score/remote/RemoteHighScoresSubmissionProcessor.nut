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
// package org.allbinary.game.score.remote

::RemoteHighScoresSubmissionProcessor <- class(::JObject) {
    static jclassname = "RemoteHighScoresSubmissionProcessor";
    static jpackage = "org.allbinary.game.score.remote";
    static jinterfaces = " RemoteHighScoresSubmissionProcessorInterface ";
    logUtil = null;
    commonStrings = null;
    noCrypt = null;

    function initFields_RemoteHighScoresSubmissionProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.noCrypt = ::NoCrypt().jinit_NoCrypt_0();
    }
    

    function jinit_RemoteHighScoresSubmissionProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RemoteHighScoresSubmissionProcessor();
        return this;
    }
    

    function process_3(remoteHighScores, abeClientInformation, highScore) {
        try {
            this.logUtil.putF_3("Begin Remote HighScores Submission", this, this.commonStrings.PROCESS);
            local gameInfoData = ::GameInfoData.getInstance_0();
            local hashtable = abeClientInformation.toHashtable_0();
            ::HashtableUtil.getInstance_0().putAll_2(highScore.getGameInfo_0().toHashtable_0(), hashtable);
            hashtable.put_2(::RemoteHighScoresData.getInstance_0().CUSTOMER_USER_NAME, "None");
            hashtable.put_2(::RemoteHighScoresData.getInstance_0().DISPLAY_NAME, ::jcall(highScore, "getName_0"));
            hashtable.put_2(gameInfoData.SOFTWARE_INFORMATION, ::jcall(remoteHighScores.getSoftwareInformation_0(), "toString_0"));
            hashtable.put_2(remoteHighScores.ASCENDING, ::jcall(remoteHighScores.getAscending_0(), "toString_0"));
            local displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
            hashtable.put_2(displayInfoSingleton.ORIENTATION, ::BooleanFactory.getInstance_0().toStringb_1(displayInfoSingleton.isPortrait_0()));
            hashtable.put_2(::RemoteHighScoresData.getInstance_0().GAME_CONFIGURATION, ::jcall(::GameConfigurationCentral.getInstance_0(), "toString_0"));
            hashtable.put_2(::RemoteHighScoresData.getInstance_0().SCORE, ::Long.toString_1(highScore.getScore_0()));
            if (::XmlRpcAbeClient.staticGet_isOnline()) {
                local resultHashtable = ::XmlRpcRemoteHighScoresClient().jinit_XmlRpcRemoteHighScoresClient_3(abeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process").get_2(hashtable, this.noCrypt);
                remoteHighScores.update_1(resultHashtable);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


