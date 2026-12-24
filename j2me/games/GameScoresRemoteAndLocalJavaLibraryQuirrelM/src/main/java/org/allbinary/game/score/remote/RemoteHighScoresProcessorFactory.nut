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

::RemoteHighScoresProcessorFactory <- class(::JObject) {
    static jclassname = "RemoteHighScoresProcessorFactory";
    static jpackage = "org.allbinary.game.score.remote";
    static jinterfaces = " ";
    static jclinitstate = [0, "RemoteHighScoresProcessorFactory"];

    function initFields_RemoteHighScoresProcessorFactory() {
    }

    function jinit_RemoteHighScoresProcessorFactory_0() {
        if (::RemoteHighScoresProcessorFactory.jclinitstate[0] != 3) ::jclinit(::RemoteHighScoresProcessorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RemoteHighScoresProcessorFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::RemoteHighScoresProcessorFactory.jclinitstate[0] != 3) {
            ::jclinit(::RemoteHighScoresProcessorFactory);
            if (!("RemoteHighScoresProcessorFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["RemoteHighScoresProcessorFactory.SINGLETON"] <- null;
                ::jstatic["RemoteHighScoresProcessorFactory.SINGLETON"] <- ::RemoteHighScoresProcessor().jinit_RemoteHighScoresProcessor_0();
            }
        }
        return ::jstatic["RemoteHighScoresProcessorFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::RemoteHighScoresProcessorFactory.jclinitstate[0] != 3) ::jclinit(::RemoteHighScoresProcessorFactory);
        ::jstatic["RemoteHighScoresProcessorFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RemoteHighScoresProcessorFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::RemoteHighScoresProcessorFactory.staticGet_SINGLETON();
    }
}


