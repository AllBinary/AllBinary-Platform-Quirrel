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

::RemoteErrorHighScoresSingletonFactory <- class(::JObject) {
    static jclassname = "RemoteErrorHighScoresSingletonFactory";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    static jclinitstate = [0, "RemoteErrorHighScoresSingletonFactory"];

    function initFields_RemoteErrorHighScoresSingletonFactory() {
    }

    function jinit_RemoteErrorHighScoresSingletonFactory_0() {
        if (::RemoteErrorHighScoresSingletonFactory.jclinitstate[0] != 3) ::jclinit(::RemoteErrorHighScoresSingletonFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RemoteErrorHighScoresSingletonFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::RemoteErrorHighScoresSingletonFactory.jclinitstate[0] != 3) {
            ::jclinit(::RemoteErrorHighScoresSingletonFactory);
            if (!("RemoteErrorHighScoresSingletonFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["RemoteErrorHighScoresSingletonFactory.SINGLETON"] <- null;
                ::jstatic["RemoteErrorHighScoresSingletonFactory.SINGLETON"] <- ::HighScores().jinit_HighScores_3(::CommonStrings.getInstance_0().LOADING, "Remote High Scores Did Not Load", ::CommonStrings.getInstance_0().PERIODS);
            }
        }
        return ::jstatic["RemoteErrorHighScoresSingletonFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::RemoteErrorHighScoresSingletonFactory.jclinitstate[0] != 3) ::jclinit(::RemoteErrorHighScoresSingletonFactory);
        ::jstatic["RemoteErrorHighScoresSingletonFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RemoteErrorHighScoresSingletonFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::RemoteErrorHighScoresSingletonFactory.staticGet_SINGLETON();
    }
}


