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

::HighScores <- class(::JObject) {
    static jclassname = "HighScores";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " HighScoresInterface ";
    orderedHighScoresList = null;
    name = null;
    heading = null;
    columnOneHeading = null;
    columnTwoHeading = null;

    function initFields_HighScores() {
        this.orderedHighScoresList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        ;
        this.columnOneHeading = "Name";
        ;
    }
    

    function jinit_HighScores_3(name, heading, columnTwoHeading) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HighScores();
        this.name = name;
        this.heading = heading;
        this.columnTwoHeading = columnTwoHeading;
        return this;
    }
    

    function setList_1(orderedHighScoresList) {
        this.orderedHighScoresList = orderedHighScoresList;
    }
    

    function getList_0() {
        return this.orderedHighScoresList;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getTotal_0() {
        return this.getList_0().size_0();
    }
    

    function addHighScore_1(newHighScore) {
        this.orderedHighScoresList.add_1(newHighScore);
    }
    

    function getHeading_0() {
        return this.heading;
    }
    

    function getColumnOneHeading_0() {
        return this.columnOneHeading;
    }
    

    function getColumnTwoHeading_0() {
        return this.columnTwoHeading;
    }
    

    function isBestScore_1(newHighScore) {
        return false;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("HighScores: ");
        stringBuffer.append_1(this.heading);
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(::CommonLabels.getInstance_0().TOTAL_LABEL);
        stringBuffer.appendint_1(this.orderedHighScoresList.size_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


