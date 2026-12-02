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
// package org.allbinary.logic.communication.http.request.session

::WeblisketSessionData <- class(::JObject) {
    static jclassname = "WeblisketSessionData";
    static jpackage = "org.allbinary.logic.communication.http.request.session";
    static jinterfaces = " ";

    function initFields_WeblisketSessionData() {
    }
    function staticGet_INVALIDATESESSION() {
        if (!("WeblisketSessionData.INVALIDATESESSION" in ::jstatic)) {
            ::jstatic["WeblisketSessionData.INVALIDATESESSION"] <- null;
            ::jstatic["WeblisketSessionData.INVALIDATESESSION"] <- "SESSION_INVALIDATE_SESSION";
        }
        return ::jstatic["WeblisketSessionData.INVALIDATESESSION"];
    }
    function staticSet_INVALIDATESESSION(value) {
        ::jstatic["WeblisketSessionData.INVALIDATESESSION"] <- value;
        return value;
    };
    function staticGet_ATTEMPTS() {
        if (!("WeblisketSessionData.ATTEMPTS" in ::jstatic)) {
            ::jstatic["WeblisketSessionData.ATTEMPTS"] <- null;
            ::jstatic["WeblisketSessionData.ATTEMPTS"] <- "SESSION_ATTEMPTS";
        }
        return ::jstatic["WeblisketSessionData.ATTEMPTS"];
    }
    function staticSet_ATTEMPTS(value) {
        ::jstatic["WeblisketSessionData.ATTEMPTS"] <- value;
        return value;
    };
    function staticGet_TIMEOUT() {
        if (!("WeblisketSessionData.TIMEOUT" in ::jstatic)) {
            ::jstatic["WeblisketSessionData.TIMEOUT"] <- null;
            ::jstatic["WeblisketSessionData.TIMEOUT"] <- "SESSION_TIMEOUT";
        }
        return ::jstatic["WeblisketSessionData.TIMEOUT"];
    }
    function staticSet_TIMEOUT(value) {
        ::jstatic["WeblisketSessionData.TIMEOUT"] <- value;
        return value;
    };
    function staticGet_REMOVABLEUSERNAME() {
        if (!("WeblisketSessionData.REMOVABLEUSERNAME" in ::jstatic)) {
            ::jstatic["WeblisketSessionData.REMOVABLEUSERNAME"] <- null;
            ::jstatic["WeblisketSessionData.REMOVABLEUSERNAME"] <- "SESSION_REMOVABLE_USER_NAME";
        }
        return ::jstatic["WeblisketSessionData.REMOVABLEUSERNAME"];
    }
    function staticSet_REMOVABLEUSERNAME(value) {
        ::jstatic["WeblisketSessionData.REMOVABLEUSERNAME"] <- value;
        return value;
    };
    function staticGet_REMOVABLEPASSWORD() {
        if (!("WeblisketSessionData.REMOVABLEPASSWORD" in ::jstatic)) {
            ::jstatic["WeblisketSessionData.REMOVABLEPASSWORD"] <- null;
            ::jstatic["WeblisketSessionData.REMOVABLEPASSWORD"] <- "SESSION_REMOVABLE_PASSWORD";
        }
        return ::jstatic["WeblisketSessionData.REMOVABLEPASSWORD"];
    }
    function staticSet_REMOVABLEPASSWORD(value) {
        ::jstatic["WeblisketSessionData.REMOVABLEPASSWORD"] <- value;
        return value;
    };
    function staticGet_REMOVABLENEWPASSWORD() {
        if (!("WeblisketSessionData.REMOVABLENEWPASSWORD" in ::jstatic)) {
            ::jstatic["WeblisketSessionData.REMOVABLENEWPASSWORD"] <- null;
            ::jstatic["WeblisketSessionData.REMOVABLENEWPASSWORD"] <- "SESSION_REMOVABLE_NEW_PASSWORD";
        }
        return ::jstatic["WeblisketSessionData.REMOVABLENEWPASSWORD"];
    }
    function staticSet_REMOVABLENEWPASSWORD(value) {
        ::jstatic["WeblisketSessionData.REMOVABLENEWPASSWORD"] <- value;
        return value;
    };
    function staticGet_REMOVABLEREENTERNEWPASSWORD() {
        if (!("WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD" in ::jstatic)) {
            ::jstatic["WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD"] <- null;
            ::jstatic["WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD"] <- "SESSION_REMOVABLE_REENTER_NEW_PASSWORD";
        }
        return ::jstatic["WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD"];
    }
    function staticSet_REMOVABLEREENTERNEWPASSWORD(value) {
        ::jstatic["WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD"] <- value;
        return value;
    };
    function staticGet_AUTHENTICATED() {
        if (!("WeblisketSessionData.AUTHENTICATED" in ::jstatic)) {
            ::jstatic["WeblisketSessionData.AUTHENTICATED"] <- null;
            ::jstatic["WeblisketSessionData.AUTHENTICATED"] <- "SESSION_AUTHENTICATED";
        }
        return ::jstatic["WeblisketSessionData.AUTHENTICATED"];
    }
    function staticSet_AUTHENTICATED(value) {
        ::jstatic["WeblisketSessionData.AUTHENTICATED"] <- value;
        return value;
    };
    

    function jinit_WeblisketSessionData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WeblisketSessionData();
        return this;
    }
}


