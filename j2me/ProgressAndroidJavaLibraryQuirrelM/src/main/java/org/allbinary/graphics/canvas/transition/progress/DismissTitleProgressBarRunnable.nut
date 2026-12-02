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

::DismissTitleProgressBarRunnable <- class(::ProgressRunnable) {
    static jclassname = "DismissTitleProgressBarRunnable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    logUtil = null;
    ZOOM_OUT_AND_IN = null;

    function initFields_DismissTitleProgressBarRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.ZOOM_OUT_AND_IN = [::TransistionTypes.getInstance_0().ZOOM_OUT, ::TransistionTypes.getInstance_0().ZOOM_IN];
    }
    

    function jinit_DismissTitleProgressBarRunnable_2(midletActivity, progressCanvas) {
        ::ProgressRunnable.jinit_ProgressRunnable_2.call(this, midletActivity, progressCanvas);
        this.initFields_DismissTitleProgressBarRunnable();
        return this;
    }
    

    function run_0() {
        try {
            this.midletActivity.onDismissProgress_1(this.ZOOM_OUT_AND_IN);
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


