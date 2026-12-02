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

::LicenseType <- class(::JObject) {
    static jclassname = "LicenseType";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    name = null;

    function initFields_LicenseType() {
        this.name = null;
    }
    

    function jinit_LicenseType_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseType();
        this.setName_1(name);
        return this;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getName_0() {
        return this.name;
    }
}


