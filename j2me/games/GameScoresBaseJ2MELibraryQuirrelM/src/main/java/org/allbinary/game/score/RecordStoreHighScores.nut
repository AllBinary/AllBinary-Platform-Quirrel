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

::RecordStoreHighScores <- class(::HighScores) {
    static jclassname = "RecordStoreHighScores";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    static jclinitstate = [0, "RecordStoreHighScores"];
    logUtil = null;
    commonStrings = null;
    platformRecordIdUtil = null;
    tsUtil = null;
    RECORD_ID = null;
    MAXHIGHSCORES = 0;
    gameInfo = null;
    abeClientInformation = null;
    recordComparatorInterface = null;

    function initFields_RecordStoreHighScores() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.platformRecordIdUtil = ::PlatformRecordIdUtil.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
        this.RECORD_ID = "_HS";
        this.MAXHIGHSCORES = 100;
        ;
        ;
        ;
    }
    function staticGet_hashTable() {
        if (::RecordStoreHighScores.jclinitstate[0] != 3) {
            ::jclinit(::RecordStoreHighScores);
            if (!("RecordStoreHighScores.hashTable" in ::jstatic)) {
                ::jstatic["RecordStoreHighScores.hashTable"] <- null;
                ::jstatic["RecordStoreHighScores.hashTable"] <- ::StdUtil.getInstance_0().createHashtable_0();
            }
        }
        return ::jstatic["RecordStoreHighScores.hashTable"];
    }
    function staticSet_hashTable(value) {
        if (::RecordStoreHighScores.jclinitstate[0] != 3) ::jclinit(::RecordStoreHighScores);
        ::jstatic["RecordStoreHighScores.hashTable"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RecordStoreHighScores, ["hashTable"]);
    }
    

    function jinit_RecordStoreHighScores_6(abeClientInformation, gameInfo, name, heading, columnTwoHeading, recordComparatorInterface) {
        if (::RecordStoreHighScores.jclinitstate[0] != 3) ::jclinit(::RecordStoreHighScores);
        ::HighScores.jinit_HighScores_3.call(this, name, heading, columnTwoHeading);
        this.initFields_RecordStoreHighScores();
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
        this.recordComparatorInterface = recordComparatorInterface;
        this.load_0();
        return this;
    }
    

    function getInstance_6(abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface) {
        if (::RecordStoreHighScores.jclinitstate[0] != 3) ::jclinit(::RecordStoreHighScores);
        local highScoresCanBeNull = ::RecordStoreHighScores.staticGet_hashTable().get_1(highScoreName);
        if ((highScoresCanBeNull == null)) {
            local highScores = ::RecordStoreHighScores().jinit_RecordStoreHighScores_6(abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface);
            ::RecordStoreHighScores.staticGet_hashTable().put_2(::jcall(highScores, "getName_0"), highScores);
            return highScores;
        }
        return highScoresCanBeNull;
    }
    

    function getRecordId_1(abeClientInformation) {
        return this.platformRecordIdUtil.getRecordId_2(abeClientInformation, ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().UNDERSCORE).append_1(this.getName_0()).append_1(this.RECORD_ID), "toString_0"));
    }
    

    function addHighScore_1(newHighScore) {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown0 = null;
        try {
            try {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Adding HighScore: ").appendlong_1(newHighScore.getScore_0()), "toString_0"), this, this.commonStrings.ADD);
            if (this.isTooManyHighScores_0()) {
                this.logUtil.putF_3("Removing Lowest Score", this, this.commonStrings.ADD);
                this.removeLowestHighScore_0();
            }
            recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(this.abeClientInformation), true);
            local highScoreBytes = newHighScore.getAsBytes_0();
            local recordId = recordStore.addRecord_3(highScoreBytes, 0, highScoreBytes.len());
            this.load_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "RecordStoreException")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            } else if (::jinstanceof(jcaught0, "IOException")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            try {
                if ((recordStore != null)) {
                    ::PreLogUtil.put_3("Closing RecordStore", this, this.commonStrings.ADD);
                    recordStore.closeRecordStore_0();
                }
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "RecordStoreException")) {
                    local e = jcaught1;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
                } else {
                    throw jcaught1;
                }
            }
        if (jthrown0 != null) throw jthrown0;
    }
    

    function removeLowestHighScore_0() {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown2 = null;
        try {
            try {
            recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(this.abeClientInformation), true);
            local recordEnum = recordStore.enumerateRecords_3(::NullRecordFilter.staticGet_NULL_RECORD_FILTER(), ::NullRecordComparator.staticGet_NULL_RECORD_COMPARATOR(), true);
            local scoreComparator = (this.recordComparatorInterface);
            local bestHighScore = ::HighScore().jinit_HighScore_4(::jint(-1), "none", ::GameInfo.staticGet_NONE(), scoreComparator.getBestScore_0());
            local recordAsBytes = null;
            local byteArrayInputStream = null;
            local inputStream = null;
            while (recordEnum.hasNextElement_0()) {
                local id = recordEnum.nextRecordId_0();
                recordAsBytes = this.tsUtil.getRecord_2(recordStore, id);
                if ((recordAsBytes != null)) {
                    byteArrayInputStream = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(recordAsBytes);
                    inputStream = ::DataInputStream().jinit_DataInputStream_1(byteArrayInputStream);
                    local name = inputStream.readUTF_0();
                    local nextScore = inputStream.readLong_0();
                    local nextCurrentHighScore = ::HighScore().jinit_HighScore_4(id, name, ::GameInfo.staticGet_NONE(), nextScore);
                    if ((this.recordComparatorInterface.compare_2(nextCurrentHighScore.getAsBytes_0(), bestHighScore.getAsBytes_0()) == ::RecordComparator.staticGet_FOLLOWS())) {
                        bestHighScore = nextCurrentHighScore;
                    }
                }
            }
            if ((bestHighScore.getId_0() != ::jint(-1))) {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Removing Lowest HighScore: ").appendlong_1(bestHighScore.getScore_0()), "toString_0"), this, this.commonStrings.LOAD);
                recordStore.deleteRecord_1(bestHighScore.getId_0());
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "RecordStoreException")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "removeLowestHighScore", e);
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "removeLowestHighScore", e);
            } else {
                throw jcaught2;
            }
        }
        } catch (jfinally2) {
            jthrown2 = jfinally2;
        }
            try {
                if ((recordStore != null)) {
                    ::PreLogUtil.put_3("Closing RecordStore", this, "removeLowestHighScore");
                    recordStore.closeRecordStore_0();
                }
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "RecordStoreException")) {
                    local e = jcaught3;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "removeLowestHighScore", e);
                } else {
                    throw jcaught3;
                }
            }
        if (jthrown2 != null) throw jthrown2;
    }
    

    function load_0() {
        local recordStore = ::NullRecordStore.staticGet_NULL_RECORD_STORE();
        local jthrown4 = null;
        try {
            try {
            recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(this.abeClientInformation), true);
            this.setList_1(::BasicArrayListD().jinit_BasicArrayListD_0());
            local recordEnum = recordStore.enumerateRecords_3(::NullRecordFilter.staticGet_NULL_RECORD_FILTER(), ::NullRecordComparator.staticGet_NULL_RECORD_COMPARATOR(), true);
            local recordAsBytes = null;
            local byteArrayInputStream = null;
            local inputStream = null;
            while (recordEnum.hasNextElement_0()) {
                local id = recordEnum.nextRecordId_0();
                recordAsBytes = this.tsUtil.getRecord_2(recordStore, id);
                if ((recordAsBytes != null)) {
                    byteArrayInputStream = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(recordAsBytes);
                    inputStream = ::DataInputStream().jinit_DataInputStream_1(byteArrayInputStream);
                    try {
                        local name = inputStream.readUTF_0();
                        local score = inputStream.readLong_0();
                        local newHighScore = ::HighScore().jinit_HighScore_4(id, name, ::GameInfo.staticGet_NONE(), score);
                        local list = this.getList_0();
                        local size = list.size_0();
                        local lastIndex = size;
                        for (local index = 0; (index < size); index++) {
                            local highScore = list.objectArray[index];
                            if ((this.recordComparatorInterface.compare_2(newHighScore.getAsBytes_0(), highScore.getAsBytes_0()) == ::RecordComparator.staticGet_PRECEDES())) {
                                lastIndex = index;
                                break;
                            }
                        }
                        list.addAt_2(lastIndex, newHighScore);
                    } catch (jcaught6v) {
                        local jcaught6 = ::jcatch(jcaught6v);
                        if (::jinstanceof(jcaught6, "EOFException")) {
                            local e = jcaught6;
                        this.logUtil.put_4("EOF", this, this.commonStrings.LOAD, e);
                        throw e;
                        } else {
                            throw jcaught6;
                        }
                    }
                }
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "RecordStoreNotFoundException")) {
                local e = jcaught4;
            this.logUtil.put_4("No High Scores", this, this.commonStrings.LOAD, e);
            } else if (::jinstanceof(jcaught4, "RecordStoreException")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
            } else if (::jinstanceof(jcaught4, "IOException")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
            } else if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
            } else {
                throw jcaught4;
            }
        }
        } catch (jfinally4) {
            jthrown4 = jfinally4;
        }
            try {
                if ((recordStore != null)) {
                    ::PreLogUtil.put_3("Closing RecordStore", this, this.commonStrings.LOAD);
                    recordStore.closeRecordStore_0();
                }
            } catch (jcaught5v) {
                local jcaught5 = ::jcatch(jcaught5v);
                if (::jinstanceof(jcaught5, "RecordStoreException")) {
                    local e = jcaught5;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e);
                } else {
                    throw jcaught5;
                }
            }
        if (jthrown4 != null) throw jthrown4;
    }
    

    function isTooManyHighScores_0() {
        if (((this.getList_0() != null) && (this.getList_0().size_0() < this.MAXHIGHSCORES))) {
            return false;
        } else {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("HighScores RecordStore Max Reached: ").appendint_1(this.MAXHIGHSCORES), "toString_0"), this, "isTooManyHighScores");
            return true;
        }
    }
    

    function isBestScore_1(newHighScore) {
        try {
            if (!this.isTooManyHighScores_0()) {
                this.logUtil.putF_3("Slot Available for a High Score", this, "isBestScore");
                return true;
            } else {
                local list = this.getList_0();
                local size = list.size_0();
                for (local index = 0; (index < size); index++) {
                    local highScore = list.objectArray[index];
                    if ((this.recordComparatorInterface.compare_2(newHighScore.getAsBytes_0(), highScore.getAsBytes_0()) == ::RecordComparator.staticGet_FOLLOWS())) {
                        this.logUtil.putF_3("Obtained a High Score", this, "isBestScore");
                        return true;
                    }
                }
            }
            this.logUtil.putF_3("Not a High Score", this, "isBestScore");
            return false;
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            throw e;
            } else {
                throw jcaught7;
            }
        }
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::HighScores.toString_0.call(this));
        local list = this.getList_0();
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local highScore = list.objectArray[index];
            stringBuffer.append_1(highScore.getScoreString_0());
            stringBuffer.append_1(::CommonSeps.getInstance_0().COMMA_SEP);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


