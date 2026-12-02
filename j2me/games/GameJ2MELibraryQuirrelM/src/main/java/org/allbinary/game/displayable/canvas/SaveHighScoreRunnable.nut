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
// package org.allbinary.game.displayable.canvas

::SaveHighScoreRunnable <- class(::JObject) {
    static jclassname = "SaveHighScoreRunnable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " Runnable ";
    progressCanvas = null;
    isLast = false;
    textBox = null;

    function initFields_SaveHighScoreRunnable() {
        this.progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        ;
        ;
    }
    

    function jinit_SaveHighScoreRunnable_2(isLast, textBox) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SaveHighScoreRunnable();
        this.isLast = isLast;
        this.textBox = textBox;
        return this;
    }
    

    function run_0() {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            if (this.isLast) {
                this.textBox.submit_0();
            } else {
                this.textBox.saveHighScore_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.put_4(commonStrings.EXCEPTION, this, "run", e);
            this.progressCanvas.end_0();
            } else {
                throw jcaught0;
            }
        }
    }
}


