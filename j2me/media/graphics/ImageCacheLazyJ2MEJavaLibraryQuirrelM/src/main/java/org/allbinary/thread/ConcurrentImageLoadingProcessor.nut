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
// package org.allbinary.thread

::ConcurrentImageLoadingProcessor <- class(::BaseImageLoadingProcessor) {
    static jclassname = "ConcurrentImageLoadingProcessor";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    logUtil = null;
    runnable = null;

    function initFields_ConcurrentImageLoadingProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_ConcurrentImageLoadingProcessor_1(imageCache) {
        ::BaseImageLoadingProcessor.jinit_BaseImageLoadingProcessor_0.call(this);
        this.initFields_ConcurrentImageLoadingProcessor();
        this.runnable = ::ConcurrentImageLoadingProcessor_ImageCacheRunnable().jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_2(this, imageCache);
        return this;
    }
    

    function runTask_0() {
        if (!this.runnable.isRunning_0()) {
            ::ImageThreadPool.getInstance_0().runTask_1(this.runnable);
        }
    }
}

::ConcurrentImageLoadingProcessor_ImageCacheRunnable <- class(::ABRunnable) {
    static jclassname = "ConcurrentImageLoadingProcessor_ImageCacheRunnable";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    jouter = null;
    imageCache = null;

    function initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable() {
            ;
            ;
    }
        

        function jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_2(jouter, imageCache) {
            ::ABRunnable.jinit_ABRunnable_0.call(this);
            this.initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable();
            this.jouter = jouter;
            this.imageCache = imageCache;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            try {
                this.setRunning_1(true);
                this.imageCache.waitForLoadNow_0();
                this.imageCache.loadImages_0();
                this.imageCache.loadRemainingAnimations_0();
                this.setRunning_1(false);
                local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
                if (!progressCanvas.inProgress) {
                    progressCanvas.endFromInitialLazyLoadingComplete_0();
                }
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.setRunning_1(false);
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                } else {
                    throw jcaught0;
                }
            }
        }
}


