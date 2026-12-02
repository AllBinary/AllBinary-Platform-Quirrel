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

::TestClientInformation <- class(::AbeClientInformation) {
    static jclassname = "TestClientInformation";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";

    function initFields_TestClientInformation() {
    }
    

    function jinit_TestClientInformation_0() {
        ::AbeClientInformation.jinit_AbeClientInformation_4.call(this, "Test App Name", "0.0.1", "Test App Name 0.0.1", "TA");
        this.initFields_TestClientInformation();
        return this;
    }
}


