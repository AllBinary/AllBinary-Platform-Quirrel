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

::TestRemoteHighScoresNotFinished <- class(::JObject) {
    static jclassname = "TestRemoteHighScoresNotFinished";
    static jpackage = "org.allbinary.game.score.remote";
    static jinterfaces = " ";

    function initFields_TestRemoteHighScoresNotFinished() {
    }
    function staticGet_PATH() {
        if (!("TestRemoteHighScoresNotFinished.PATH" in ::jstatic)) {
            ::jstatic["TestRemoteHighScoresNotFinished.PATH"] <- null;
            ::jstatic["TestRemoteHighScoresNotFinished.PATH"] <- "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";
        }
        return ::jstatic["TestRemoteHighScoresNotFinished.PATH"];
    }
    function staticSet_PATH(value) {
        ::jstatic["TestRemoteHighScoresNotFinished.PATH"] <- value;
        return value;
    };
    

    function jinit_TestRemoteHighScoresNotFinished_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TestRemoteHighScoresNotFinished();
        return this;
    }
    

    function main_1(args) {
        ::TestRemoteHighScoresNotFinished().jinit_TestRemoteHighScoresNotFinished_0();
    }
}


