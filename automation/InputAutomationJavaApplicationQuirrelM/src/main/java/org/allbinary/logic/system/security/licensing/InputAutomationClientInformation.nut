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
// package org.allbinary.logic.system.security.licensing

::InputAutomationClientInformation <- class(::AbeClientInformation) {
    static jclassname = "InputAutomationClientInformation";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";

    function initFields_InputAutomationClientInformation() {
    }
    

    function jinit_InputAutomationClientInformation_0() {
        ::AbeClientInformation.jinit_AbeClientInformation_4.call(this, "InputAutomationTool", "0.0.1", "InputAutomationTool 0.0.1", "IA");
        this.initFields_InputAutomationClientInformation();
        return this;
    }
}


