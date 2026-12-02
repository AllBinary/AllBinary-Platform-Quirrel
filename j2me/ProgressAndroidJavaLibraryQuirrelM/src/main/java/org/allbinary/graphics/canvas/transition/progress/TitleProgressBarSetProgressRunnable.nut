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

::TitleProgressBarSetProgressRunnable <- class(::ProgressRunnable) {
    static jclassname = "TitleProgressBarSetProgressRunnable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_TitleProgressBarSetProgressRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_TitleProgressBarSetProgressRunnable_2(midletActivity, progressCanvas) {
        ::ProgressRunnable.jinit_ProgressRunnable_2.call(this, midletActivity, progressCanvas);
        this.initFields_TitleProgressBarSetProgressRunnable();
        return this;
    }
    

    function run_0() {
        try {
            this.midletActivity.onSetProgress_2(::jd2i(this.progressCanvas.getValue_0()), this.progressCanvas.getText_0());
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


