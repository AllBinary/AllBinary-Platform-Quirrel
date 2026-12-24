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

::NoHighScoresFactory <- class(::HighScoresBase) {
    static jclassname = "NoHighScoresFactory";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoHighScoresFactory"];
    logUtil = null;
    NO_HIGH_SCORES = null;

    function initFields_NoHighScoresFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.NO_HIGH_SCORES = ::jnewarray(0, null);
    }
    function staticGet_instance() {
        if (::NoHighScoresFactory.jclinitstate[0] != 3) {
            ::jclinit(::NoHighScoresFactory);
            if (!("NoHighScoresFactory.instance" in ::jstatic)) {
                ::jstatic["NoHighScoresFactory.instance"] <- null;
                ::jstatic["NoHighScoresFactory.instance"] <- ::NoHighScoresFactory().jinit_NoHighScoresFactory_0();
            }
        }
        return ::jstatic["NoHighScoresFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::NoHighScoresFactory.jclinitstate[0] != 3) ::jclinit(::NoHighScoresFactory);
        ::jstatic["NoHighScoresFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoHighScoresFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NoHighScoresFactory.staticGet_instance();
    }
    

    function jinit_NoHighScoresFactory_0() {
        if (::NoHighScoresFactory.jclinitstate[0] != 3) ::jclinit(::NoHighScoresFactory);
        ::HighScoresBase.jinit_HighScoresBase_0.call(this);
        this.initFields_NoHighScoresFactory();
        return this;
    }
    

    function fetchHighScores_2(gameInfo, highScoresResultsListener) {
        this.logUtil.putF_3("Getting No HighScores", this, "fetchHighScores");
        highScoresResultsListener.setHighScoresArray_1(this.NO_HIGH_SCORES);
    }
    

    function createHighScoresHelper_0() {
        return ::HighScoresHelperBase().jinit_HighScoresHelperBase_0();
    }
}


