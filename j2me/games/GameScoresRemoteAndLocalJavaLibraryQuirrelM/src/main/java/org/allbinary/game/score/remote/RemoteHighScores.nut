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

::RemoteHighScores <- class(::HighScores) {
    static jclassname = "RemoteHighScores";
    static jpackage = "org.allbinary.game.score.remote";
    static jinterfaces = " ";
    static jclinitstate = [0, "RemoteHighScores"];
    logUtil = null;
    enumerationUtil = null;
    abeClientInformation = null;
    softwareInformation = null;
    ascending = null;
    ASCENDING = null;

    function initFields_RemoteHighScores() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.enumerationUtil = ::EnumerationUtil.getInstance_0();
        ;
        ;
        ;
        this.ASCENDING = "ASCENDING";
    }
    function staticGet_hashTable() {
        if (::RemoteHighScores.jclinitstate[0] != 3) {
            ::jclinit(::RemoteHighScores);
            if (!("RemoteHighScores.hashTable" in ::jstatic)) {
                ::jstatic["RemoteHighScores.hashTable"] <- null;
                ::jstatic["RemoteHighScores.hashTable"] <- ::StdUtil.getInstance_0().createHashtable_0();
            }
        }
        return ::jstatic["RemoteHighScores.hashTable"];
    }
    function staticSet_hashTable(value) {
        if (::RemoteHighScores.jclinitstate[0] != 3) ::jclinit(::RemoteHighScores);
        ::jstatic["RemoteHighScores.hashTable"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RemoteHighScores, ["hashTable"]);
    }
    

    function jinit_RemoteHighScores_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, ascending, preload) {
        if (::RemoteHighScores.jclinitstate[0] != 3) ::jclinit(::RemoteHighScores);
        ::HighScores.jinit_HighScores_3.call(this, ::jcall(gameInfo, "toString_0"), heading, columnTwoHeading);
        this.initFields_RemoteHighScores();
        this.abeClientInformation = abeClientInformation;
        this.softwareInformation = softwareInformation;
        this.setAscending_1(ascending);
        if (preload) {
            ::RemoteHighScoresProcessorFactory.getInstance_0().process_3(this, this.abeClientInformation, gameInfo);
        }
        return this;
    }
    

    function getInstance_6(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending) {
        if (::RemoteHighScores.jclinitstate[0] != 3) ::jclinit(::RemoteHighScores);
        return ::RemoteHighScores.getInstancePreload_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, true);
    }
    

    function getInstancePreload_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload) {
        if (::RemoteHighScores.jclinitstate[0] != 3) ::jclinit(::RemoteHighScores);
        local logUtil = ::LogUtil.getInstance_0();
        try {
            local highScores = ::RemoteHighScores.staticGet_hashTable().get_1(gameInfo);
            if ((highScores == null)) {
                highScores = ::RemoteHighScores().jinit_RemoteHighScores_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload);
                ::RemoteHighScores.staticGet_hashTable().put_2(gameInfo, highScores);
            }
            return highScores;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.put_4(commonStrings.EXCEPTION, ::RemoteErrorHighScoresSingletonFactory.getInstance_0(), commonStrings.GET_INSTANCE, e);
            return ::RemoteErrorHighScoresSingletonFactory.getInstance_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addHighScore_1(newHighScore) {
        ::RemoteHighScoresSubmissionProcessorFactory.getInstance_0().process_3(this, this.abeClientInformation, newHighScore);
    }
    

    function update_1(hashtable) {
        this.getList_0().clear_0();
        local vector = hashtable.get_1(::RemoteHighScoresData.getInstance_0().HIGH_SCORES);
        if ((vector != null)) {
            local size = vector.size_0();
            for (local index = 0; (index < size); index++) {
                local highScoreVector = vector.get_1(index);
                local displayName = highScoreVector.get_1(0);
                local score = highScoreVector.get_1(1);
                local longScore = ::Long.parseLong_1(score);
                local highScore = ::HighScore().jinit_HighScore_4(::jint(-1), displayName, null, longScore);
                this.getList_0().add_1(highScore);
            }
        } else {
            local NEXT_ELEMENT = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().NEXT).append_1("Element: "), "toString_0");
            local commonStrings = ::CommonStrings.getInstance_0();
            local enumeration = hashtable.elements_0();
            local nextElement = null;
            while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
                nextElement = this.enumerationUtil.nextElement_1(enumeration);
                this.logUtil.putF_3((NEXT_ELEMENT + ::jstr(nextElement)), this, commonStrings.PROCESS);
            }
        }
    }
    

    function setAscending_1(ascending) {
        this.ascending = ascending;
    }
    

    function getAscending_0() {
        return this.ascending;
    }
    

    function getSoftwareInformation_0() {
        return this.softwareInformation;
    }
}


