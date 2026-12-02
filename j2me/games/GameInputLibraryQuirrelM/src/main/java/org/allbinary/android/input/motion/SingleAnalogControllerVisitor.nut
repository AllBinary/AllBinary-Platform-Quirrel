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
// package org.allbinary.android.input.motion

::SingleAnalogControllerVisitor <- class(::AnalogControllerVisitor) {
    static jclassname = "SingleAnalogControllerVisitor";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";
    playerInputId = 0;

    function initFields_SingleAnalogControllerVisitor() {
        ;
    }
    

    function jinit_SingleAnalogControllerVisitor_1(playerInputId) {
        ::AnalogControllerVisitor.jinit_AnalogControllerVisitor_0.call(this);
        this.initFields_SingleAnalogControllerVisitor();
        this.playerInputId = playerInputId;
        return this;
    }
    

    function process_2(allbinaryLayerManager, analogLocationInputProcessor) {
        local analogLocationInput = ::AnalogLocationInputFactory.getInstance_0().getInstanceForPlayer_1(this.playerInputId);
        analogLocationInputProcessor.process_2(allbinaryLayerManager, analogLocationInput);
    }
}


