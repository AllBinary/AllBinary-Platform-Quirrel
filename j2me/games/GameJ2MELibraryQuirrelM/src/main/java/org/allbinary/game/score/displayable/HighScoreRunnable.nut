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
// package org.allbinary.game.score.displayable

::HighScoreRunnable <- class(::ARunnable) {
    static jclassname = "HighScoreRunnable";
    static jpackage = "org.allbinary.game.score.displayable";
    static jinterfaces = " ";
    highScoresCanvas = null;

    function initFields_HighScoreRunnable() {
        ;
    }
    

    function jinit_HighScoreRunnable_1(highScoresCanvas) {
        ::ARunnable.jinit_ARunnable_0.call(this);
        this.initFields_HighScoreRunnable();
        this.highScoresCanvas = highScoresCanvas;
        return this;
    }
    

    function run_0() {
        local commonStrings = ::CommonStrings.getInstance_0();
        local logUtil = ::LogUtil.getInstance_0();
        local highScoresCanvas = this.highScoresCanvas;
        try {
            local isHTML = ::J2MEUtil.isHTML_0();
            if (!isHTML) {
                while (!highScoresCanvas.hasPainted) {
                }
                highScoresCanvas.hasPainted = false;
            }
            local stringMaker = ::StringMaker().jinit_StringMaker_0();
            local systemWrapper = ::ABSystemWrapper.getInstance_0();
            local currentTimeMillis = systemWrapper.currentTimeMillis_0();
            logUtil.putF_3(::jcall(stringMaker.append_1("HighScoresCanvas - Request repaint to be sure: ").appendlong_1(currentTimeMillis), "toString_0"), this, commonStrings.RUN);
            highScoresCanvas.repaintBehavior.onChangeRepaint_1(highScoresCanvas);
            if (!isHTML) {
                while (!highScoresCanvas.hasPainted) {
                }
            }
            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
            logUtil.putF_3(::jcall(stringMaker.append_1("HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ").appendlong_1(currentTimeMillis), "toString_0"), this, commonStrings.RUN);
            highScoresCanvas.executeUpdate_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


