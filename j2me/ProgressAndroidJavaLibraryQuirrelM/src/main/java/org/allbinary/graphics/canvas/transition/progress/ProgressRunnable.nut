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

::ProgressRunnable <- class(::ARunnable) {
    static jclassname = "ProgressRunnable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    midletActivity = null;
    progressCanvas = null;

    function initFields_ProgressRunnable() {
        ;
        ;
    }
    

    function jinit_ProgressRunnable_2(midletActivity, progressCanvas) {
        ::ARunnable.jinit_ARunnable_0.call(this);
        this.initFields_ProgressRunnable();
        local midletActivity2 = midletActivity;
        this.midletActivity = midletActivity2;
        this.progressCanvas = progressCanvas;
        return this;
    }
    

    function run_0() {
    }
}


