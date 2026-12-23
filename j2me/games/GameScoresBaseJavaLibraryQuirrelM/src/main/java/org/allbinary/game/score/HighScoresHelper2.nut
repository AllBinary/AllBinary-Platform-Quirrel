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

::HighScoresHelper2 <- class(::HighScoresHelperBase) {
    static jclassname = "HighScoresHelper2";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    circularIndexUtil = null;
    selectedHighScores = null;

    function initFields_HighScoresHelper2() {
        this.circularIndexUtil = ::CircularIndexUtil.createInstanceAt_2(0, 0);
        this.selectedHighScores = ::NullHighScoresSingletonFactory.getInstance_0();
    }

    function jinit_HighScoresHelper2_0() {
        ::HighScoresHelperBase.jinit_HighScoresHelperBase_0.call(this);
        this.initFields_HighScoresHelper2();
        return this;
    }
    

    function setSelectedHighScores_1(selectedHighScores) {
        this.selectedHighScores = selectedHighScores;
    }
    

    function getSelectedHighScores_0() {
        return this.selectedHighScores;
    }
    

    function setHighScoresArray_1(highScoresArrayP) {
        ::HighScoresHelperBase.setHighScoresArray_1.call(this, highScoresArrayP);
        this.circularIndexUtil.setSize_1(this.highScoresArrayP.len());
        this.selectHighScores_0();
    }
    

    function selectHighScores_0() {
        if ((this.highScoresArrayP.len() == 0)) {
            this.setSelectedHighScores_1(::NullHighScoresSingletonFactory.getInstance_0());
            return;
        }
        this.circularIndexUtil.next_0();
        local highScores = this.highScoresArrayP[this.circularIndexUtil.getIndex_0()];
        local index = 0;
        while (((highScores.getTotal_0() < 1) && (index < this.highScoresArrayP.len()))) {
            highScores = this.highScoresArrayP[this.circularIndexUtil.next_0()];
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        this.setSelectedHighScores_1(highScores);
    }
}


