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
// package org.allbinary.graphics.form.item

::LimitCommandsVisitor <- class(::Visitor) {
    static jclassname = "LimitCommandsVisitor";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";
    isNotSmallDisplay = false;

    function initFields_LimitCommandsVisitor() {
        ;
    }
    

    function jinit_LimitCommandsVisitor_0() {
        ::Visitor.jinit_Visitor_0.call(this);
        this.initFields_LimitCommandsVisitor();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.isNotSmallDisplay = (((displayInfo.isPortrait_0() && (displayInfo.getLastHeight_0() > ::ScreenInfo.getInstance_0().SMALL_WIDTH))) || ((!displayInfo.isPortrait_0() && (displayInfo.getLastHeight_0() > ::ScreenInfo.getInstance_0().SMALL_HEIGHT))));
        return this;
    }
    

    function visit_1(anyType) {
        local command = anyType;
        local booleanFactory = ::BooleanFactory.getInstance_0();
        if ((((this.isNotSmallDisplay || (command.getPriority_0() == 1)) || (command == ::GameCommandsFactory.getInstance_0().EXIT_COMMAND)) || (command == ::GameCommandsFactory.getInstance_0().EXIT_WITHOUT_PROGRESS_COMMAND))) {
            return booleanFactory.TRUE;
        } else {
            return booleanFactory.FALSE;
        }
    }
}


