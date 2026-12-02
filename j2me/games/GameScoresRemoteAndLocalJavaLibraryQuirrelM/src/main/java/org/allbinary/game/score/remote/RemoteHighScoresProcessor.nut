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

::RemoteHighScoresProcessor <- class(::JObject) {
    static jclassname = "RemoteHighScoresProcessor";
    static jpackage = "org.allbinary.game.score.remote";
    static jinterfaces = " RemoteHighScoresProcessorInterface ";
    logUtil = null;
    commonStrings = null;
    noCrypt = null;

    function initFields_RemoteHighScoresProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.noCrypt = ::NoCrypt().jinit_NoCrypt_0();
    }
    

    function jinit_RemoteHighScoresProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RemoteHighScoresProcessor();
        return this;
    }
    

    function process_3(remoteHighScores, abeClientInformation, gameInfo) {
        this.logUtil.putF_3("Begin Remote HighScores Retrieval", this, this.commonStrings.PROCESS);
        local gameInfoData = ::GameInfoData.getInstance_0();
        local hashtable = abeClientInformation.toHashtable_0();
        ::HashtableUtil.getInstance_0().putAll_2(gameInfo.toHashtable_0(), hashtable);
        hashtable.put_2(gameInfoData.SOFTWARE_INFORMATION, ::jcall(remoteHighScores.getSoftwareInformation_0(), "toString_0"));
        hashtable.put_2(remoteHighScores.ASCENDING, ::jcall(remoteHighScores.getAscending_0(), "toString_0"));
        local displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        hashtable.put_2(displayInfoSingleton.ORIENTATION, ::BooleanFactory.getInstance_0().toStringb_1(displayInfoSingleton.isPortrait_0()));
        hashtable.put_2(::RemoteHighScoresData.getInstance_0().GAME_CONFIGURATION, ::jcall(::GameConfigurationCentral.getInstance_0(), "toString_0"));
        if (::XmlRpcAbeClient.staticGet_isOnline()) {
            local resultHashtable = ::XmlRpcRemoteHighScoresClient().jinit_XmlRpcRemoteHighScoresClient_3(abeClientInformation, "highscoresservicessl.php", "HighScoresService.process").get_2(hashtable, this.noCrypt);
            remoteHighScores.update_1(resultHashtable);
        }
    }
}


