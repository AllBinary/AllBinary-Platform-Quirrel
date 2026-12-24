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

::RemoteHighScoresSubmissionProcessorFactory <- class(::JObject) {
    static jclassname = "RemoteHighScoresSubmissionProcessorFactory";
    static jpackage = "org.allbinary.game.score.remote";
    static jinterfaces = " ";
    static jclinitstate = [0, "RemoteHighScoresSubmissionProcessorFactory"];

    function initFields_RemoteHighScoresSubmissionProcessorFactory() {
    }

    function jinit_RemoteHighScoresSubmissionProcessorFactory_0() {
        if (::RemoteHighScoresSubmissionProcessorFactory.jclinitstate[0] != 3) ::jclinit(::RemoteHighScoresSubmissionProcessorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RemoteHighScoresSubmissionProcessorFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::RemoteHighScoresSubmissionProcessorFactory.jclinitstate[0] != 3) {
            ::jclinit(::RemoteHighScoresSubmissionProcessorFactory);
            if (!("RemoteHighScoresSubmissionProcessorFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["RemoteHighScoresSubmissionProcessorFactory.SINGLETON"] <- null;
                ::jstatic["RemoteHighScoresSubmissionProcessorFactory.SINGLETON"] <- ::RemoteHighScoresSubmissionProcessor().jinit_RemoteHighScoresSubmissionProcessor_0();
            }
        }
        return ::jstatic["RemoteHighScoresSubmissionProcessorFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::RemoteHighScoresSubmissionProcessorFactory.jclinitstate[0] != 3) ::jclinit(::RemoteHighScoresSubmissionProcessorFactory);
        ::jstatic["RemoteHighScoresSubmissionProcessorFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RemoteHighScoresSubmissionProcessorFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::RemoteHighScoresSubmissionProcessorFactory.staticGet_SINGLETON();
    }
}


