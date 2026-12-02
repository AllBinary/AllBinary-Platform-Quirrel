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

::PopupCommandFormInputProcessor <- class(::CommandFormInputProcessor) {
    static jclassname = "PopupCommandFormInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";

    function initFields_PopupCommandFormInputProcessor() {
    }
    

    function jinit_PopupCommandFormInputProcessor_5(gameKeyEventList, playerInputId, gameCanvas, form, popupMenuInputProcessor) {
        ::CommandFormInputProcessor.jinit_CommandFormInputProcessor_4.call(this, gameKeyEventList, playerInputId, gameCanvas, form);
        this.initFields_PopupCommandFormInputProcessor();
        return this;
    }
    

    function processInput_1(key) {
        return ::CommandFormInputProcessor.processInput_1.call(this, key);
    }
    

    function processMotionInput_1(motionGestureEvent) {
        ::CommandFormInputProcessor.processMotionInput_1.call(this, motionGestureEvent);
    }
}


