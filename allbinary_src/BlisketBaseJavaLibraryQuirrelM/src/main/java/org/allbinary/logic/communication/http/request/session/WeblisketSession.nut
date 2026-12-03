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

::WeblisketSession <- class(::JObject) {
    static jclassname = "WeblisketSession";
    static jpackage = "org.allbinary.logic.communication.http.request.session";
    static jinterfaces = " WeblisketSessionInterface ";
    session = null;

    function initFields_WeblisketSession() {
        ;
    }
    

    // jquirrel overload: HashMap PageContext
    function jinit_WeblisketSession_2_jo1(hashMap, pageContext) {
        this.jinit_WeblisketSession_2(hashMap, pageContext.getRequest_0());
        return this;
    }
    

    // jquirrel overload: HashMap HttpServletRequest
    function jinit_WeblisketSession_2_jo2(hashMap, httpServletRequest) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WeblisketSession();
        local propertiesHashMap = hashMap;
        local request = httpServletRequest;
        this.session = request.getSession_1(true);
        if ((this.getStoreName_0() == null)) {
            this.setStoreName_1(propertiesHashMap.get_1(::StoreFrontData.getInstance_0().NAME));
        }
        return this;
    }

    // Quirrel: Java overloads of jinit_WeblisketSession_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_WeblisketSession_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "HashMap PageContext")) return this.jinit_WeblisketSession_2_jo1(jarg0, jarg1);
        return this.jinit_WeblisketSession_2_jo2(jarg0, jarg1);
    }
    

    function getId_0() {
        return this.session.getId_0();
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
    

    function setRole_1(aRole) {
        this.session.setAttribute_2(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"), aRole);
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
    

    function getRole_0() {
        local userRole = this.session.getAttribute_1(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"));
        if ((userRole != null)) {
            return ::UserRoleB.getRole_1(userRole.getBasicUserRole_0().getRole_0());
        } else {
            return null;
        }
    }
    

    function getOrder_0() {
        local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getStoreName_0());
        local basketName = storeFrontInterface.getBasketName_0();
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", basketName)) {
            local orderInterface = this.session.getAttribute_1(basketName);
            if ((orderInterface == null)) {
                orderInterface = ::Order().jinit_Order_1(::Basket().jinit_Basket_0());
            }
            this.session.setAttribute_2(basketName, orderInterface);
            return orderInterface;
        } else {
            throw ::Exception().jinit_Exception_1("Basket Name Not Found");
        }
    }
    

    function setAuthenticated_1(value) {
        this.session.setAttribute_2(::WeblisketSessionData.staticGet_AUTHENTICATED(), ::BooleanFactory.getInstance_0().FALSE_STRING);
    }
    

    function clear_0() {
        this.session.removeAttribute_1(::WeblisketSessionData.staticGet_AUTHENTICATED());
        this.session.removeAttribute_1(::WeblisketSessionData.staticGet_TIMEOUT());
        this.session.removeAttribute_1(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"));
        this.session.removeAttribute_1(::UserData.staticGet_USERNAME());
    }
    

    function getCreationTime_0() {
        return this.session.getCreationTime_0();
    }
    

    function getLastAccessedTime_0() {
        return this.session.getLastAccessedTime_0();
    }
    

    function removeBasket_0() {
        local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getStoreName_0());
        local basketName = storeFrontInterface.getBasketName_0();
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", basketName)) {
            this.session.removeAttribute_1(basketName);
        }
    }
}


