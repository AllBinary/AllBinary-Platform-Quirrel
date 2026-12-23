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
// package org.allbinary.graphics.canvas.transition.progress

::TitleProgressBarPortionSetProgressRunnable <- class(::ProgressRunnable) {
    static jclassname = "TitleProgressBarPortionSetProgressRunnable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_TitleProgressBarPortionSetProgressRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_TitleProgressBarPortionSetProgressRunnable_2(midletActivity, progressCanvas) {
        ::ProgressRunnable.jinit_ProgressRunnable_2.call(this, midletActivity, progressCanvas);
        this.initFields_TitleProgressBarPortionSetProgressRunnable();
        return this;
    }
    

    function run_0() {
        try {
            local progressCanvas = this.progressCanvas;
            this.midletActivity.onSetProgress_2(::jd2i((::jtofloat(this.progressCanvas.getValue_0() + ::jtofloat(::jfdiv(this.progressCanvas.getMaxValue_0(), (::jtofloat(progressCanvas.getPortion_0())).tofloat()))))), this.progressCanvas.getText_0());
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


