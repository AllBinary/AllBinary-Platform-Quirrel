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
// package org.allbinary.globals

::MESSAGES <- class(::JObject) {
    static jclassname = "MESSAGES";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";

    function initFields_MESSAGES() {
    }
    function staticGet_CONTACTADMIN() {
        if (!("MESSAGES.CONTACTADMIN" in ::jstatic)) {
            ::jstatic["MESSAGES.CONTACTADMIN"] <- null;
            ::jstatic["MESSAGES.CONTACTADMIN"] <- "Please contact the administrator.";
        }
        return ::jstatic["MESSAGES.CONTACTADMIN"];
    }
    function staticSet_CONTACTADMIN(value) {
        ::jstatic["MESSAGES.CONTACTADMIN"] <- value;
        return value;
    };
    

    function jinit_MESSAGES_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MESSAGES();
        return this;
    }
}


