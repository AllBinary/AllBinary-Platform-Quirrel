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

::DemoGameRunnable <- class(::GameRunnable) {
    static jclassname = "DemoGameRunnable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    logUtil = null;
    demoCanvas = null;
    gameTickTimeDelayHelper = null;

    function initFields_DemoGameRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
    }
    

    function jinit_DemoGameRunnable_1(demoCanvas) {
        ::GameRunnable.jinit_GameRunnable_0.call(this);
        this.initFields_DemoGameRunnable();
        this.demoCanvas = demoCanvas;
        return this;
    }
    

    function run_0() {
        try {
            this.demoCanvas.getLoopTimeHelperP_0().setStartTime_1(this.gameTickTimeDelayHelper.setStartTime_0());
            this.demoCanvas.processGame_0();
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
    

    function processLoopSleep_0() {
        this.demoCanvas.processLoopSleep_0();
    }
}


