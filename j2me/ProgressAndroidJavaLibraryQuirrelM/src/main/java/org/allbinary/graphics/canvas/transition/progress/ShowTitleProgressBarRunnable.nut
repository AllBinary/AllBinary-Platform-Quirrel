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

::ShowTitleProgressBarRunnable <- class(::ProgressRunnable) {
    static jclassname = "ShowTitleProgressBarRunnable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    logUtil = null;
    FADE_IN_HALF = null;

    function initFields_ShowTitleProgressBarRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.FADE_IN_HALF = [::TransistionTypes.getInstance_0().FADE_IN_TO_HALF_ALPHA, ::TransistionTypes.getInstance_0().FADE_IN_FROM_HALF_ALPHA];
    }
    

    function jinit_ShowTitleProgressBarRunnable_2(midletActivity, progressCanvas) {
        ::ProgressRunnable.jinit_ProgressRunnable_2.call(this, midletActivity, progressCanvas);
        this.initFields_ShowTitleProgressBarRunnable();
        return this;
    }
    

    function run_0() {
        try {
            this.midletActivity.onShowProgress_2(false, this.FADE_IN_HALF);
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


