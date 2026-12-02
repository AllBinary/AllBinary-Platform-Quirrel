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
// package admin.tags

::AuthenticationTag <- class(::CustomTagSupport) {
    static jclassname = "AuthenticationTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    command = null;
    userName = null;
    password = null;
    newPassword = null;
    roles = null;
    propertiesHashMap = null;

    function initFields_AuthenticationTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.command = null;
        ;
        ;
        this.newPassword = null;
        this.roles = null;
        this.propertiesHashMap = null;
    }
    

    function jinit_AuthenticationTag_0() {
        ::CustomTagSupport.jinit_CustomTagSupport_0.call(this);
        this.initFields_AuthenticationTag();
        local stringUtil = ::StringUtil.getInstance_0();
        this.userName = stringUtil.EMPTY_STRING;
        this.password = stringUtil.EMPTY_STRING;
        return this;
    }
    

    function setCommand_1(command) {
        this.command = command;
    }
    

    function setUserName_1(userName) {
        this.userName = userName;
    }
    

    function setPassword_1(value) {
        this.password = value;
    }
    

    function setNewPassword_1(value) {
        this.newPassword = value;
    }
    

    function setRoles_1(values) {
        this.roles = values;
    }
    

    function changePassword_0() {
        try {
            local anyType = ::AuthenticationRequestHelperFactory().jinit_AuthenticationRequestHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("changePassword", null);
            local result = method.invoke_2(anyType, null);
            return ::jcall(result, "booleanValue_0");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "changePassword()", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function newPassword_0() {
        try {
            local anyType = ::AuthenticationRequestHelperFactory().jinit_AuthenticationRequestHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("newPassword", null);
            local result = method.invoke_2(anyType, null);
            return ::jcall(result, "booleanValue_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "newPassword()", e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function invalidateSession_0() {
        try {
            local anyType = ::AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("invalidateSession", null);
            local resultInteger = method.invoke_2(anyType, null);
            return ::jcall(resultInteger, "intValue_0");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            throw e;
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "invalidateSession()", e);
            }
            return ::TagSupport.staticGet_SKIP_BODY();
            } else {
                throw jcaught2;
            }
        }
    }
    

    function isSessionOld_0() {
        try {
            local anyType = ::AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local method = helperClass.getMethod_2("isSessionOld", null);
            local resultBoolean = method.invoke_2(anyType, null);
            return ::jcall(resultBoolean, "booleanValue_0");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "LicensingException")) {
                local e = jcaught3;
            throw e;
            } else if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isSessionOld()", e);
            }
            return false;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function isRoleValid_0() {
        try {
            local anyType = ::AuthenticationRequestHelperFactory().jinit_AuthenticationRequestHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local methodParams = [::jgetclass(this.userName), ::jgetclass(this.password), ::jgetclass(this.roles)];
            local method = addressHelperClass.getMethod_2("isRoleValid", methodParams);
            local methodArgs = [this.userName, this.password, this.roles];
            local resultBoolean = method.invoke_2(anyType, methodArgs);
            return ::jcall(resultBoolean, "booleanValue_0");
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "LicensingException")) {
                local e = jcaught4;
            throw e;
            } else if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isRoleValid()", e);
            }
            return false;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function validRole_0() {
        try {
            local anyType = ::AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("validRole", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "LicensingException")) {
                local e = jcaught5;
            throw e;
            } else if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            local error_ = "Failed to set valid role";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "validRole()", e);
            }
            return error_;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function invalidRole_0() {
        try {
            local anyType = ::AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("invalidRole", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "LicensingException")) {
                local e = jcaught6;
            throw e;
            } else if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            local error_ = "Failed to set role invalid";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "invalidRole()", e);
            }
            return error_;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function isAuthenticationSessionValid_0() {
        try {
            local anyType = ::AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local methodParams = [::jgetclass(this.roles)];
            local method = addressHelperClass.getMethod_2("isAuthenticationSessionValid", methodParams);
            local methodArgs = [this.roles];
            local resultBoolean = method.invoke_2(anyType, methodArgs);
            return ::jcall(resultBoolean, "booleanValue_0");
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "LicensingException")) {
                local e = jcaught7;
            throw e;
            } else if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isAuthenticationSessionValid()", e);
            }
            return false;
            } else {
                throw jcaught7;
            }
        }
    }
    

    function processIfNewLogin_0() {
        try {
            local anyType = ::AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local methodParams = [::jgetclass(this.userName), ::jgetclass(this.password)];
            local method = helperClass.getMethod_2("processIfNewLogin", methodParams);
            local methodArgs = [this.userName, this.password];
            local resultBoolean = method.invoke_2(anyType, methodArgs);
            return ::jcall(resultBoolean, "booleanValue_0");
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "LicensingException")) {
                local e = jcaught8;
            throw e;
            } else if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "processIfNewLogin()", e);
            }
            return false;
            } else {
                throw jcaught8;
            }
        }
    }
    

    function processInvalidation_0() {
        try {
            local anyType = ::AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("processInvalidation", null);
            local resultBoolean = method.invoke_2(anyType, null);
            return ::jcall(resultBoolean, "booleanValue_0");
        } catch (jcaught9v) {
            local jcaught9 = ::jcatch(jcaught9v);
            if (::jinstanceof(jcaught9, "LicensingException")) {
                local e = jcaught9;
            throw e;
            } else if (::jinstanceof(jcaught9, "Exception")) {
                local e = jcaught9;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isSetToInvalidate()", e);
            }
            return false;
            } else {
                throw jcaught9;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            local stringUtil = ::StringUtil.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                local request = this.pageContext.getRequest_0();
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1(" Request URI: ");
                stringBuffer.append_1(request.getRequestURI_0());
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.tagStrings.DO_START_TAG);
            }
            if ((this.command != null)) {
                this.propertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
                if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_NEWPASSWORD()) == 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                        this.logUtil.putF_3("New Password", this, this.tagStrings.DO_START_TAG);
                    }
                    if (!this.newPassword_0()) {
                        this.pageContext.getOut_0().print_1("New Password Request Failed.<p/>");
                        return ::jinheritedstatic(::AuthenticationTag, "EVAL_BODY_INCLUDE");
                    } else {
                        this.pageContext.getOut_0().print_1("New Password Was Sent.<p/>");
                        return ::jinheritedstatic(::AuthenticationTag, "SKIP_BODY");
                    }
                } else if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_CHANGEPASSWORD()) == 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                        this.logUtil.putF_3("Change Password", this, this.tagStrings.DO_START_TAG);
                    }
                    if (!this.changePassword_0()) {
                        this.pageContext.getOut_0().print_1("Password Change Attempt Failed.<p/>");
                        return ::jinheritedstatic(::AuthenticationTag, "EVAL_BODY_INCLUDE");
                    } else {
                        this.pageContext.getOut_0().print_1("Password Changed Successfully.<p/>");
                        return ::jinheritedstatic(::AuthenticationTag, "SKIP_BODY");
                    }
                } else if ((::jcall(this.command, "compareTo_1", ::WeblisketSessionData.staticGet_INVALIDATESESSION()) == 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                        this.logUtil.putF_3("INVALIDATESESSION", this, this.tagStrings.DO_START_TAG);
                    }
                    return this.invalidateSession_0();
                } else {
                    if (this.isSessionOld_0()) {
                        if (this.processInvalidation_0()) {
                            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                                this.logUtil.putF_3("Processing Invalidation", this, this.tagStrings.DO_START_TAG);
                            }
                            this.pageContext.getOut_0().print_1("Please login again.<p>");
                            if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_PROCESSBODYIFAUTHENTICATED()) == 0)) {
                                return ::TagSupport.staticGet_SKIP_BODY();
                            } else {
                                return ::TagSupport.staticGet_EVAL_BODY_INCLUDE();
                            }
                        } else {
                            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                                this.logUtil.putF_3("Preparing session for invalidation", this, this.tagStrings.DO_START_TAG);
                            }
                            if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_PROCESSBODYIFAUTHENTICATED()) == 0)) {
                                return ::TagSupport.staticGet_SKIP_BODY();
                            } else {
                                return ::TagSupport.staticGet_EVAL_BODY_INCLUDE();
                            }
                        }
                    }
                    if (((((((this.userName == null) || (::jcall(this.userName, "compareTo_1", stringUtil.EMPTY_STRING) == 0))) && (((this.password == null) || (::jcall(this.password, "compareTo_1", stringUtil.EMPTY_STRING) == 0)))) && (this.roles != null)) && this.isAuthenticationSessionValid_0())) {
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                            this.logUtil.putF_3("Authenticated session is valid", this, this.tagStrings.DO_START_TAG);
                        }
                        if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_PROCESSBODYIFAUTHENTICATED()) == 0)) {
                            return ::TagSupport.staticGet_EVAL_BODY_INCLUDE();
                        } else {
                            return ::TagSupport.staticGet_SKIP_BODY();
                        }
                    }
                    if ((((this.userName != null) && (this.password != null)) && this.processIfNewLogin_0())) {
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                            this.logUtil.putF_3("Processing new login.", this, this.tagStrings.DO_START_TAG);
                        }
                        if (this.isRoleValid_0()) {
                            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                                this.logUtil.putF_3("Role is valid - Processing new login", this, this.tagStrings.DO_START_TAG);
                            }
                            this.pageContext.getOut_0().print_1(this.validRole_0());
                            if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_PROCESSBODYIFAUTHENTICATED()) == 0)) {
                                return ::jinheritedstatic(::AuthenticationTag, "EVAL_BODY_INCLUDE");
                            } else {
                                return ::jinheritedstatic(::AuthenticationTag, "SKIP_BODY");
                            }
                        } else {
                            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                                this.logUtil.putF_3("Role is not valid - Processing new login", this, this.tagStrings.DO_START_TAG);
                            }
                            this.pageContext.getOut_0().print_1(this.invalidRole_0());
                            if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_PROCESSBODYIFAUTHENTICATED()) == 0)) {
                                return ::jinheritedstatic(::AuthenticationTag, "SKIP_BODY");
                            } else {
                                return ::jinheritedstatic(::AuthenticationTag, "EVAL_BODY_INCLUDE");
                            }
                        }
                    } else {
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                            this.logUtil.putF_3("Invalid Login", this, this.tagStrings.DO_START_TAG);
                        }
                        if (((((this.userName != null) && (::jcall(this.userName, "compareTo_1", stringUtil.EMPTY_STRING) != 0)) && (this.password != null)) && (::jcall(this.password, "compareTo_1", stringUtil.EMPTY_STRING) != 0))) {
                            this.pageContext.getOut_0().print_1("Sorry your username and/or password is invalid.<p/>");
                        }
                    }
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Major authentication error - userName: ").append_1(this.userName).append_1(" Password: ").append_1(this.password).append_1(" Command: ").append_1(this.command), "toString_0"), this, this.tagStrings.DO_START_TAG);
                    }
                    if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_PROCESSBODYIFAUTHENTICATED()) == 0)) {
                        return ::TagSupport.staticGet_SKIP_BODY();
                    } else {
                        return ::TagSupport.staticGet_EVAL_BODY_INCLUDE();
                    }
                }
            }
            return ::jinheritedstatic(::AuthenticationTag, "SKIP_BODY");
        } catch (jcaught10v) {
            local jcaught10 = ::jcatch(jcaught10v);
            if (::jinstanceof(jcaught10, "LicensingException")) {
                local e = jcaught10;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::AuthenticationTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught10, "Exception")) {
                local e = jcaught10;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::AuthenticationTag, "SKIP_BODY");
            } else {
                throw jcaught10;
            }
        }
    }
}


