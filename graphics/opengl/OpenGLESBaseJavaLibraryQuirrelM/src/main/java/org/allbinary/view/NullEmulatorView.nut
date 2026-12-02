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
// package org.allbinary.view

::NullEmulatorView <- class(::JObject) {
    static jclassname = "NullEmulatorView";
    static jpackage = "org.allbinary.view";
    static jinterfaces = " EmulatorViewInterface ";

    function initFields_NullEmulatorView() {
    }

    function jinit_NullEmulatorView_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullEmulatorView();
        return this;
    }
    function staticGet_NULL_EMULATOR_VIEW() {
        if (!("NullEmulatorView.NULL_EMULATOR_VIEW" in ::jstatic)) {
            ::jstatic["NullEmulatorView.NULL_EMULATOR_VIEW"] <- null;
            ::jstatic["NullEmulatorView.NULL_EMULATOR_VIEW"] <- ::NullEmulatorView().jinit_NullEmulatorView_0();
        }
        return ::jstatic["NullEmulatorView.NULL_EMULATOR_VIEW"];
    }
    function staticSet_NULL_EMULATOR_VIEW(value) {
        ::jstatic["NullEmulatorView.NULL_EMULATOR_VIEW"] <- value;
        return value;
    };
    

    function setMidlet_1(midlet) {
    }
    

    function onEmulatorInitComplete_1(midletActivity) {
    }
    

    function onSetDisplayable_1(displayable) {
    }
}


