/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::LastFetchHighScoresFactory <- class(::JObject) {
    static jclassname = "LastFetchHighScoresFactory";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    highScoresArray = null;

    function initFields_LastFetchHighScoresFactory() {
        this.highScoresArray = ::NoHighScoresFactory.getInstance_0().NO_HIGH_SCORES;
    }

    function jinit_LastFetchHighScoresFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LastFetchHighScoresFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("LastFetchHighScoresFactory.instance" in ::jstatic)) {
            ::jstatic["LastFetchHighScoresFactory.instance"] <- null;
            ::jstatic["LastFetchHighScoresFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["LastFetchHighScoresFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LastFetchHighScoresFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        if ((::LastFetchHighScoresFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::LastFetchHighScoresFactory.staticSet_instance(::LastFetchHighScoresFactory().jinit_LastFetchHighScoresFactory_0());
        }
        return ::LastFetchHighScoresFactory.staticGet_instance();
    }
}


