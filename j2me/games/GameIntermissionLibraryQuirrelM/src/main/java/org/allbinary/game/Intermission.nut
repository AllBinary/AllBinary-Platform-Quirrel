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
// package org.allbinary.game

::Intermission <- class(::JObject) {
    static jclassname = "Intermission";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " IntermissionInterface ";
    enabled = false;
    timeElapsedHelper = null;
    intermissionEnableListener = null;

    function initFields_Intermission() {
        this.enabled = false;
        this.timeElapsedHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        this.intermissionEnableListener = ::NullIntermissionEnableListener.getInstance_0();
    }
    

    function jinit_Intermission_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Intermission();
        return this;
    }
    

    function setListener_1(enableListener) {
        this.intermissionEnableListener = enableListener;
    }
    

    function getTimeDelayHelper_0() {
        return this.timeElapsedHelper;
    }
    

    function setEnabled_1(enabled) {
        this.enabled = enabled;
        if (this.isEnabled_0()) {
            this.getTimeDelayHelper_0().setStartTimeTNT_0();
        }
        this.intermissionEnableListener.notifyIntermission_1(enabled);
    }
    

    function isEnabled_0() {
        return this.enabled;
    }
}


