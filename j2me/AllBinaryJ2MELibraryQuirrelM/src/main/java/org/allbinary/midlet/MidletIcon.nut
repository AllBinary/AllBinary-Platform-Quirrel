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
// package org.allbinary.midlet

::MidletIcon <- class(::JObject) {
    static jclassname = "MidletIcon";
    static jpackage = "org.allbinary.midlet";
    static jinterfaces = " ";

    function initFields_MidletIcon() {
    }

    function jinit_MidletIcon_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MidletIcon();
        return this;
    }
    function staticGet_RESOURCE() {
        if (!("MidletIcon.RESOURCE" in ::jstatic)) {
            ::jstatic["MidletIcon.RESOURCE"] <- null;
            ::jstatic["MidletIcon.RESOURCE"] <- "icon";
        }
        return ::jstatic["MidletIcon.RESOURCE"];
    }
    function staticSet_RESOURCE(value) {
        ::jstatic["MidletIcon.RESOURCE"] <- value;
        return value;
    };
}


