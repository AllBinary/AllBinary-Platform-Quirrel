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

::DemoGameStartupRunnable <- class(::ABRunnable) {
    static jclassname = "DemoGameStartupRunnable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    logUtil = null;
    demoCanvas = null;

    function initFields_DemoGameStartupRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    function staticGet_TYPE() {
        if (!("DemoGameStartupRunnable.TYPE" in ::jstatic)) {
            ::jstatic["DemoGameStartupRunnable.TYPE"] <- 0;
            ::jstatic["DemoGameStartupRunnable.TYPE"] <- 4;
        }
        return ::jstatic["DemoGameStartupRunnable.TYPE"];
    }
    function staticSet_TYPE(value) {
        ::jstatic["DemoGameStartupRunnable.TYPE"] <- value;
        return value;
    };
    

    function jinit_DemoGameStartupRunnable_1(demoCanvas) {
        ::ABRunnable.jinit_ABRunnable_0.call(this);
        this.initFields_DemoGameStartupRunnable();
        this.demoCanvas = demoCanvas;
        return this;
    }
    

    function run_0() {
        try {
            this.setRunning_1(true);
            this.demoCanvas.stopGameDemo_0();
            this.demoCanvas.create_0();
            this.demoCanvas.start_0();
            this.setRunning_1(false);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.setRunning_1(false);
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getType_0() {
        return ::DemoGameStartupRunnable.staticGet_TYPE();
    }
}


