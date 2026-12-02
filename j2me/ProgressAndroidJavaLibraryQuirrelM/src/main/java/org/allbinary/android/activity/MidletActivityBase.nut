/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.android.activity

::MidletActivityBase <- class(::Activity) {
    static jclassname = "MidletActivityBase";
    static jpackage = "org.allbinary.android.activity";
    static jinterfaces = " GameFeatureListenerInterface GameInitializedListenerInterface SimpleProgressActivityInterface KeyInputViewCompositeInterface GenericMotionEventVerifyInterface ";

    function initFields_MidletActivityBase() {
    }

    function jinit_MidletActivityBase_0() {
        ::Activity.jinit_Activity_0.call(this);
        this.initFields_MidletActivityBase();
        return this;
    }
    

    function onGameFeatureChange_1(gameFeatureEvent) {
    }
    

    function onEvent_1(eventObject) {
    }
    

    function onGameInitialized_1(gameInitializedEvent) {
    }
    

    function onSetProgress_2(value, text) {
    }
    

    function onDismissProgress_1(animationSequence) {
    }
    

    function onShowProgress_2(indeterminate, animationSequence) {
    }
    

    function getRootView_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getView_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setKeyInputView_1(keyInputView) {
    }
    

    function onGenericMotionEvent_1(event) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


