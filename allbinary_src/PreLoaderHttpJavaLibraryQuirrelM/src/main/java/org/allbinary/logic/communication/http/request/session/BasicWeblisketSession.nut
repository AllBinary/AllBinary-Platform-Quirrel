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

::BasicWeblisketSession <- class(::JObject) {
    static jclassname = "BasicWeblisketSession";
    static jpackage = "org.allbinary.logic.communication.http.request.session";
    static jinterfaces = " ";
    session = null;
    pageContext = null;

    function initFields_BasicWeblisketSession() {
        ;
        ;
    }
    

    function jinit_BasicWeblisketSession_1(pageContext) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicWeblisketSession();
        this.pageContext = pageContext;
        local request = pageContext.getRequest_0();
        this.session = request.getSession_1(true);
        return this;
    }
    

    function setRole_1(aRole) {
        this.session.setAttribute_2(::jcall(::BasicUserRoleData.staticGet_NAME(), "toString_0"), aRole);
    }
    

    function getRole_0() {
        return this.session.getAttribute_1(::jcall(::BasicUserRoleData.staticGet_NAME(), "toString_0"));
    }
    

    function setPassword_1(password) {
        this.session.setAttribute_2(::UserData.staticGet_PASSWORD(), password);
    }
    

    function setUserName_1(userName) {
        this.session.setAttribute_2(::UserData.staticGet_USERNAME(), userName);
    }
    

    function setPaymentMethod_1(value) {
        this.session.setAttribute_2(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), value);
    }
    

    function setAuthenticated_0() {
        this.session.setAttribute_2(::WeblisketSessionData.staticGet_AUTHENTICATED(), ::BooleanFactory.getInstance_0().TRUE_STRING);
    }
    

    function setAttempts_1(value) {
        this.session.setAttribute_2(::WeblisketSessionData.staticGet_ATTEMPTS(), value);
    }
    

    function setTimeout_1(value) {
        this.session.setAttribute_2(::WeblisketSessionData.staticGet_TIMEOUT(), value);
    }
    

    function setStoreName_1(value) {
        this.session.setAttribute_2(::StoreFrontData.getInstance_0().NAME, value);
    }
    

    function getWebAppPath_0() {
        return this.session.getAttribute_1(::GLOBALS2.staticGet_WEBAPPPATH());
    }
    

    function getUserName_0() {
        return this.session.getAttribute_1(::UserData.staticGet_USERNAME());
    }
    

    function getPassword_0() {
        return this.session.getAttribute_1(::UserData.staticGet_PASSWORD());
    }
    

    function getPaymentMethod_0() {
        return this.session.getAttribute_1(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"));
    }
    

    function getAuthentication_0() {
        return this.session.getAttribute_1(::WeblisketSessionData.staticGet_AUTHENTICATED());
    }
    

    function getAttempts_0() {
        return this.session.getAttribute_1(::WeblisketSessionData.staticGet_ATTEMPTS());
    }
    

    function getTimeout_0() {
        return this.session.getAttribute_1(::WeblisketSessionData.staticGet_TIMEOUT());
    }
    

    function getStoreName_0() {
        return this.session.getAttribute_1(::StoreFrontData.getInstance_0().NAME);
    }
    

    function setAuthenticated_1(value) {
        this.session.setAttribute_2(::WeblisketSessionData.staticGet_AUTHENTICATED(), ::BooleanFactory.getInstance_0().FALSE_STRING);
    }
    

    function clear_0() {
        this.session.removeAttribute_1(::WeblisketSessionData.staticGet_AUTHENTICATED());
        this.session.removeAttribute_1(::WeblisketSessionData.staticGet_TIMEOUT());
        this.session.removeAttribute_1(::jcall(::BasicUserRoleData.staticGet_NAME(), "toString_0"));
        this.session.removeAttribute_1(::UserData.staticGet_USERNAME());
    }
    

    function getCreationTime_0() {
        return this.session.getCreationTime_0();
    }
    

    function getLastAccessedTime_0() {
        local lastAccessedTime = this.session.getLastAccessedTime_0();
        return lastAccessedTime;
    }
}


