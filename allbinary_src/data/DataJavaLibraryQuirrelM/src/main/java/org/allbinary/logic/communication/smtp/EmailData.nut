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
// package org.allbinary.logic.communication.smtp

::EmailData <- class(::JObject) {
    static jclassname = "EmailData";
    static jpackage = "org.allbinary.logic.communication.smtp";
    static jinterfaces = " ";

    function initFields_EmailData() {
    }
    function staticGet_SERVER() {
        if (!("EmailData.SERVER" in ::jstatic)) {
            ::jstatic["EmailData.SERVER"] <- null;
            ::jstatic["EmailData.SERVER"] <- "EMAIL_SERVER";
        }
        return ::jstatic["EmailData.SERVER"];
    }
    function staticSet_SERVER(value) {
        ::jstatic["EmailData.SERVER"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("EmailData.NAME" in ::jstatic)) {
            ::jstatic["EmailData.NAME"] <- null;
            ::jstatic["EmailData.NAME"] <- "EMAIL_NAME";
        }
        return ::jstatic["EmailData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["EmailData.NAME"] <- value;
        return value;
    };
    function staticGet_FROM() {
        if (!("EmailData.FROM" in ::jstatic)) {
            ::jstatic["EmailData.FROM"] <- null;
            ::jstatic["EmailData.FROM"] <- "EMAIL_FROM";
        }
        return ::jstatic["EmailData.FROM"];
    }
    function staticSet_FROM(value) {
        ::jstatic["EmailData.FROM"] <- value;
        return value;
    };
    function staticGet_TO() {
        if (!("EmailData.TO" in ::jstatic)) {
            ::jstatic["EmailData.TO"] <- null;
            ::jstatic["EmailData.TO"] <- "EMAIL_TO";
        }
        return ::jstatic["EmailData.TO"];
    }
    function staticSet_TO(value) {
        ::jstatic["EmailData.TO"] <- value;
        return value;
    };
    function staticGet_CC() {
        if (!("EmailData.CC" in ::jstatic)) {
            ::jstatic["EmailData.CC"] <- null;
            ::jstatic["EmailData.CC"] <- "EMAIL_CC";
        }
        return ::jstatic["EmailData.CC"];
    }
    function staticSet_CC(value) {
        ::jstatic["EmailData.CC"] <- value;
        return value;
    };
    function staticGet_BCC() {
        if (!("EmailData.BCC" in ::jstatic)) {
            ::jstatic["EmailData.BCC"] <- null;
            ::jstatic["EmailData.BCC"] <- "EMAIL_BCC";
        }
        return ::jstatic["EmailData.BCC"];
    }
    function staticSet_BCC(value) {
        ::jstatic["EmailData.BCC"] <- value;
        return value;
    };
    function staticGet_SUBJECT() {
        if (!("EmailData.SUBJECT" in ::jstatic)) {
            ::jstatic["EmailData.SUBJECT"] <- null;
            ::jstatic["EmailData.SUBJECT"] <- "EMAIL_SUBJECT";
        }
        return ::jstatic["EmailData.SUBJECT"];
    }
    function staticSet_SUBJECT(value) {
        ::jstatic["EmailData.SUBJECT"] <- value;
        return value;
    };
    function staticGet_CONTENT() {
        if (!("EmailData.CONTENT" in ::jstatic)) {
            ::jstatic["EmailData.CONTENT"] <- null;
            ::jstatic["EmailData.CONTENT"] <- "EMAIL_CONTENT";
        }
        return ::jstatic["EmailData.CONTENT"];
    }
    function staticSet_CONTENT(value) {
        ::jstatic["EmailData.CONTENT"] <- value;
        return value;
    };
    

    function jinit_EmailData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailData();
        return this;
    }
}


