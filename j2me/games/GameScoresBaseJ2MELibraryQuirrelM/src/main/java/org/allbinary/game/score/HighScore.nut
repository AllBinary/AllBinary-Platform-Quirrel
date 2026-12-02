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

::HighScore <- class(::JObject) {
    static jclassname = "HighScore";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    id = 0;
    name = null;
    gameInfo = null;
    score = 0;
    scoreString = null;

    function initFields_HighScore() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_HighScore_4(id, name, gameInfo, score) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HighScore();
        this.id = id;
        this.name = name;
        this.gameInfo = gameInfo;
        this.score = score;
        this.scoreString = ::Long.toString_1(this.score);
        return this;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getScore_0() {
        return this.score;
    }
    

    function getAsBytes_0() {
        local byteArrayOutputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
        local outputStream = ::DataOutputStream().jinit_DataOutputStream_1(byteArrayOutputStream);
        outputStream.writeUTF_1(this.getName_0());
        outputStream.writeLong_1(this.getScore_0());
        return byteArrayOutputStream.toByteArray_0();
    }
    

    function getGameInfo_0() {
        return this.gameInfo;
    }
    

    function getScoreString_0() {
        return this.scoreString;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function toString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.name).append_1(commonSeps.COLON).appendlong_1(this.score).append_1(commonSeps.FORWARD_SLASH).append_1(this.scoreString), "toString_0");
    }
}


