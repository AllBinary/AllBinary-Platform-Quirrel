/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::LazyProgressCanvas <- class(::ProgressCanvas) {
    static jclassname = "LazyProgressCanvas";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";

    function initFields_LazyProgressCanvas() {
    }
    

    function jinit_LazyProgressCanvas_3(title, backgroundBasicColor, foregroundBasicColor) {
        ::ProgressCanvas.jinit_ProgressCanvas_3.call(this, title, backgroundBasicColor, foregroundBasicColor);
        this.initFields_LazyProgressCanvas();
        return this;
    }
    

    function start_0() {
        ::ProgressCanvas.start_0.call(this);
        this.hasPainted = false;
    }
    

    function end_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.endActual_0();
            this.paintable = this.GAUGE_PAINTABLE;
            ::ImageCacheFactory.getInstance_0().runTask_0();
            ::ImageCacheFactory.getInstance_0().progressEnded_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.putF_3(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function inGame_0() {
        this.inGameProcessor = ::Processor.getInstance_0();
    }
    

    function endFromInitialLazyLoadingComplete_0() {
        ::ProgressCanvas.endFromInitialLazyLoadingComplete_0.call(this);
        this.paintable = ::NullPaintable.getInstance_0();
    }
    

    function endIfPaintedSinceStart_0() {
        if (((this.paintable == this.GAUGE_PAINTABLE) && this.hasPainted)) {
            this.endFromInitialLazyLoadingComplete_0();
        }
    }
}


