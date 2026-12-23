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

::HighScoresHelper <- class(::HighScoresHelperBase) {
    static jclassname = "HighScoresHelper";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    circularIndexUtil = null;
    lastIndex = 0;

    function initFields_HighScoresHelper() {
        this.circularIndexUtil = ::CircularIndexUtil.createInstanceAt_2(0, 0);
        this.lastIndex = ::jint(-1);
    }

    function jinit_HighScoresHelper_0() {
        ::HighScoresHelperBase.jinit_HighScoresHelperBase_0.call(this);
        this.initFields_HighScoresHelper();
        return this;
    }
    

    function setHighScoresArray_1(highScoresArrayP) {
        ::HighScoresHelperBase.setHighScoresArray_1.call(this, highScoresArrayP);
        this.circularIndexUtil.setSize_1(this.highScoresArrayP.len());
    }
    

    function getNextHighScores_0() {
        local highScores = this.highScoresArrayP[this.circularIndexUtil.getIndex_0()];
        local index = 0;
        while (((((highScores.getTotal_0() < 1) || (this.lastIndex == this.circularIndexUtil.getIndex_0()))) && (index < this.highScoresArrayP.len()))) {
            this.circularIndexUtil.next_0();
            highScores = this.highScoresArrayP[this.circularIndexUtil.getIndex_0()];
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        this.lastIndex = this.circularIndexUtil.getIndex_0();
        return highScores;
    }
    

    function isAnyHighScores_0() {
        if ((this.highScoresArrayP.len() < 1)) {
            return false;
        }
        local anyScores = false;
        local highScores = null;
        for (local index = ::jint(this.highScoresArrayP.len() - 1); (index >= 0); index--) {
            highScores = this.highScoresArrayP[index];
            if ((highScores.getTotal_0() > 0)) {
                anyScores = true;
            }
        }
        return anyScores;
    }
}


