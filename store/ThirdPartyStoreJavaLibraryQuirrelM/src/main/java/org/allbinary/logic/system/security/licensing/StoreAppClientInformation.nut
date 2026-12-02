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

::StoreAppClientInformation <- class(::AbeClientInformation) {
    static jclassname = "StoreAppClientInformation";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " LongArrayIdentifierInterface ";
    longArrayIdentifier = null;

    function initFields_StoreAppClientInformation() {
        ;
    }
    

    function jinit_StoreAppClientInformation_5(name, version, specialName, shortName, longArrayIdentifier) {
        ::AbeClientInformation.jinit_AbeClientInformation_4.call(this, name, version, specialName, shortName);
        this.initFields_StoreAppClientInformation();
        this.longArrayIdentifier = longArrayIdentifier;
        return this;
    }
    

    function getLongArrayIdentifier_0() {
        return this.longArrayIdentifier;
    }
}


