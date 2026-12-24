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

::NullHighScoresSingletonFactory <- class(::JObject) {
    static jclassname = "NullHighScoresSingletonFactory";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullHighScoresSingletonFactory"];

    function initFields_NullHighScoresSingletonFactory() {
    }

    function jinit_NullHighScoresSingletonFactory_0() {
        if (::NullHighScoresSingletonFactory.jclinitstate[0] != 3) ::jclinit(::NullHighScoresSingletonFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullHighScoresSingletonFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::NullHighScoresSingletonFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullHighScoresSingletonFactory);
            if (!("NullHighScoresSingletonFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["NullHighScoresSingletonFactory.SINGLETON"] <- null;
                ::jstatic["NullHighScoresSingletonFactory.SINGLETON"] <- ::HighScores().jinit_HighScores_3(::CommonStrings.getInstance_0().LOADING, "High Scores Not Loaded", ::CommonStrings.getInstance_0().PERIODS);
            }
        }
        return ::jstatic["NullHighScoresSingletonFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NullHighScoresSingletonFactory.jclinitstate[0] != 3) ::jclinit(::NullHighScoresSingletonFactory);
        ::jstatic["NullHighScoresSingletonFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullHighScoresSingletonFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NullHighScoresSingletonFactory.staticGet_SINGLETON();
    }
}


