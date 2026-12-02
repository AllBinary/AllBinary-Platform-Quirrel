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

::LicensingException <- class(::Exception) {
    static jclassname = "LicensingException";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";

    function initFields_LicensingException() {
    }
    function staticGet_serialVersionUID() {
        if (!("LicensingException.serialVersionUID" in ::jstatic)) {
            ::jstatic["LicensingException.serialVersionUID"] <- 0;
            ::jstatic["LicensingException.serialVersionUID"] <- 1;
        }
        return ::jstatic["LicensingException.serialVersionUID"];
    }
    function staticSet_serialVersionUID(value) {
        ::jstatic["LicensingException.serialVersionUID"] <- value;
        return value;
    };
    

    function jinit_LicensingException_0() {
        ::Exception.jinit_Exception_0.call(this);
        this.initFields_LicensingException();
        return this;
    }
    

    function jinit_LicensingException_1(msg) {
        ::Exception.jinit_Exception_1.call(this, msg);
        this.initFields_LicensingException();
        return this;
    }
}


