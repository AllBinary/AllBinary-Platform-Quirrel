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
// package org.allbinary.logic.communication.http.request

::AbResponseHandler <- class(::JObject) {
    static jclassname = "AbResponseHandler";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_AbResponseHandler() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_AbResponseHandler_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbResponseHandler();
        return this;
    }
    

    function sendJspTagRedirect_2(pageContext, e) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                logUtil.put_4("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e);
            }
            ::AbResponseHandler.sendRedirect_2(pageContext, ::FREEBLISKET_PATH_GLOBALS.getInstance_0().ERRORPAGE);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e2 = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LICENSINGERROR)) {
                logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e);
            }
            throw ::JspTagException().jinit_JspTagException_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function sendServletRedirect_2(pageContext, e) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                logUtil.put_4("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e);
            }
            ::AbResponseHandler.sendRedirect_2(pageContext, ::FREEBLISKET_PATH_GLOBALS.getInstance_0().ERRORPAGE);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e2 = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LICENSINGERROR)) {
                logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e);
            }
            throw ::ServletException().jinit_ServletException_0();
            } else {
                throw jcaught1;
            }
        }
    }
    

    function sendJspTagLicensingRedirect_2(pageContext, e) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                logUtil.put_4("Licensing Exception", "AbResponseHandler", "sendJspTagLicensingRedirect()", e);
            }
            ::AbResponseHandler.sendRedirect_2(pageContext, ::FREEBLISKET_PATH_GLOBALS.getInstance_0().LICENSEERRORPAGE);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e2 = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LICENSINGERROR)) {
                logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendJspTagLicensingRedirect", e);
            }
            throw ::JspTagException().jinit_JspTagException_0();
            } else {
                throw jcaught2;
            }
        }
    }
    

    function sendServletLicensingRedirect_2(pageContext, e) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                logUtil.put_4("Licensing Exception", "AbResponseHandler", "sendServletLicensingRedirect()", e);
            }
            ::AbResponseHandler.sendRedirect_2(pageContext, ::FREEBLISKET_PATH_GLOBALS.getInstance_0().LICENSEERRORPAGE);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e2 = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LICENSINGERROR)) {
                logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendServletLicensingRedirect", e);
            }
            throw ::ServletException().jinit_ServletException_0();
            } else {
                throw jcaught3;
            }
        }
    }
    

    function sendRedirect_2(pageContext, page) {
        local request = pageContext.getRequest_0();
        local response = pageContext.getResponse_0();
        local requestDispatcher = request.getRequestDispatcher_1(page);
        if (response.isCommitted_0()) {
            response.sendRedirect_1(page);
        } else {
            try {
                requestDispatcher.forward_2(request, response);
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "Exception")) {
                    local e = jcaught4;
                pageContext.getOut_0().print_1(("Error: " + page));
                } else {
                    throw jcaught4;
                }
            }
        }
    }
}


