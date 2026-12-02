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

::ScoreComparator <- class(::JObject) {
    static jclassname = "ScoreComparator";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " RecordComparator ";
    logUtil = null;
    isHighestBest = false;

    function initFields_ScoreComparator() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_ScoreComparator_1(isHighestBest) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScoreComparator();
        this.isHighestBest = isHighestBest;
        return this;
    }
    

    function getBestScore_0() {
        return (this.isHighestBest ? ::Long.staticGet_MAX_VALUE() : 0);
    }
    

    function compare_2(recordOne, recordTwo) {
        local byteArrayInputStreamOne = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(recordOne);
        local inputStreamOne = ::DataInputStream().jinit_DataInputStream_1(byteArrayInputStreamOne);
        local byteArrayInputStreamTwo = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(recordTwo);
        local inputStreamTwo = ::DataInputStream().jinit_DataInputStream_1(byteArrayInputStreamTwo);
        local scoreOne = 0;
        local scoreTwo = 0;
        try {
            inputStreamOne.readUTF_0();
            inputStreamTwo.readUTF_0();
            scoreOne = inputStreamOne.readLong_0();
            scoreTwo = inputStreamTwo.readLong_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "EOFException")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "compare", e);
            } else if (::jinstanceof(jcaught0, "IOException")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "compare", e);
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "compare", e);
            } else {
                throw jcaught0;
            }
        }
        if (this.isHighestBest) {
            return this.getHighTooLow_2(scoreOne, scoreTwo);
        } else {
            return this.getLowTooHigh_2(scoreOne, scoreTwo);
        }
    }
    

    function getHighTooLow_2(scoreOne, scoreTwo) {
        if ((scoreOne > scoreTwo)) {
            return ::RecordComparator.staticGet_PRECEDES();
        } else if ((scoreOne < scoreTwo)) {
            return ::RecordComparator.staticGet_FOLLOWS();
        } else {
            return ::RecordComparator.staticGet_EQUIVALENT();
        }
    }
    

    function getLowTooHigh_2(scoreOne, scoreTwo) {
        if ((scoreOne < scoreTwo)) {
            return ::RecordComparator.staticGet_PRECEDES();
        } else if ((scoreOne > scoreTwo)) {
            return ::RecordComparator.staticGet_FOLLOWS();
        } else {
            return ::RecordComparator.staticGet_EQUIVALENT();
        }
    }
}


