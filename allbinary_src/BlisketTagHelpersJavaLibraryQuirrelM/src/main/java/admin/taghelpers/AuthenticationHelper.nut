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
// package admin.taghelpers

::AuthenticationHelper <- class(::TagHelper) {
    static jclassname = "AuthenticationHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    weblisketSession = null;
    authenticated = null;
    sessionUserName = null;
    role = null;
    timeout = null;
    attemptsInteger = null;

    function initFields_AuthenticationHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.authenticated = null;
        this.sessionUserName = null;
        this.role = null;
        this.timeout = null;
        this.attemptsInteger = null;
    }
    

    // jquirrel overload: HashMap PageContext
    function jinit_AuthenticationHelper_2_jo1(hashMap, pageContext) {
        this.jinit_AuthenticationHelper_2(hashMap, pageContext.getRequest_0());
        return this;
    }
    

    // jquirrel overload: HashMap HttpServletRequest
    function jinit_AuthenticationHelper_2_jo2(hashMap, httpServletRequest) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_AuthenticationHelper();
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, httpServletRequest);
        this.getFormData_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATION)) {
            this.logUtil.putF_3(this.outputSessionInfo_0(), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }

    // Quirrel: Java overloads of jinit_AuthenticationHelper_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_AuthenticationHelper_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "HashMap PageContext")) return this.jinit_AuthenticationHelper_2_jo1(jarg0, jarg1);
        return this.jinit_AuthenticationHelper_2_jo2(jarg0, jarg1);
    }
    

    function getFormData_0() {
        this.authenticated = this.weblisketSession.getAuthentication_0();
        this.sessionUserName = this.weblisketSession.getUserName_0();
        this.role = this.weblisketSession.getRole_0();
        this.attemptsInteger = this.weblisketSession.getAttempts_0();
        this.timeout = this.weblisketSession.getTimeout_0();
    }
    

    function invalidateSession_0() {
        try {
            this.weblisketSession.clear_0();
            return ::TagSupport.staticGet_EVAL_BODY_INCLUDE();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "invalidateSession()", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function isSessionOld_0() {
        if ((this.role != null)) {
            local timeCreated = this.weblisketSession.getCreationTime_0();
            local sessionTimout = this.role.getSessionTimeout_0();
            local calendar = ::Calendar.getInstance_0();
            local timeFirst = (calendar.getTimeInMillis_0() - sessionTimout);
            if ((timeFirst > timeCreated)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATION)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("Session Is Old - Timeout: ");
                    stringBuffer.appendlong_1(sessionTimout);
                    stringBuffer.append_1(" Eval: ");
                    stringBuffer.appendlong_1(timeFirst);
                    stringBuffer.append_1(" > ");
                    stringBuffer.appendlong_1(timeCreated);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "isSessionOld()");
                }
                return true;
            }
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATION)) {
                this.logUtil.putF_3("Role Is Not In Session", this, "isSessionOld()");
            }
        }
        return this.isRarelyUsedSession_0();
    }
    

    function isRarelyUsedSession_0() {
        if ((this.role != null)) {
            local timeCreated = this.weblisketSession.getCreationTime_0();
            local lastAccess = this.weblisketSession.getLastAccessedTime_0();
            local inactivityAllowed = this.role.getSessionInactivityTimeout_0();
            local calendar = ::Calendar.getInstance_0();
            local timeFirst = (calendar.getTimeInMillis_0() - lastAccess);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATION)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Session Is Rarely Used - Timeout: ");
                stringBuffer.appendlong_1(lastAccess);
                stringBuffer.append_1(" Eval: ");
                stringBuffer.appendlong_1(timeFirst);
                stringBuffer.append_1(" > ");
                stringBuffer.appendlong_1(inactivityAllowed);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "isRarelyUsedSession()");
            }
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATION)) {
                this.logUtil.putF_3("Role Is Not In Session", this, "isRarelyUsedSession()");
            }
        }
        return false;
    }
    

    function validRole_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Trying New login<p/>");
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to set valid role";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "validRole()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function invalidRole_0() {
        try {
            this.weblisketSession.setAuthenticated_1(false);
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Sorry your username and password is invalid on this page. ");
            stringBuffer.append_1("Trying New login<p/>");
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to set role invalid";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "invalidRole()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function isAuthenticated_0() {
        if (::BooleanUtil.getInstance_0().getFromString_1(this.authenticated)) {
            return true;
        } else {
            return false;
        }
    }
    

    function isAuthenticationSessionValid_1(roles) {
        try {
            if ((this.role != null)) {
                if (this.isAuthenticated_0()) {
                    if ((this.sessionUserName != null)) {
                        local basicUserRole = this.role.getBasicUserRole_0();
                        local basicUserRoleArray = roles.toArray_0();
                        local size = basicUserRoleArray.len();
                        for (local index = 0; (index < size); index++) {
                            local mustBeOfRole = basicUserRoleArray[index];
                            if (::jcall(basicUserRole, "equals_1", mustBeOfRole)) {
                                if (::jcall(basicUserRole, "equals_1", ::UserRoleFactory.getInstance_0().CUSTOMER)) {
                                    local userEntityInterface = ::UserEntityFactory.getInstance_0();
                                    local userInterface = userEntityInterface.getUser_1(this.sessionUserName);
                                    if (!::jcall(userInterface.isSessionValid_0(), "booleanValue_0")) {
                                        return false;
                                    }
                                }
                                return true;
                            }
                        }
                    }
                    return false;
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATION)) {
                    this.logUtil.putF_3("Role Is Not In Session", this, "isAuthenticationSessionValid()");
                }
            }
            return false;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isAuthenticatedSessionValid()", e);
            }
            return false;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function nextAttempt_0() {
        if (((this.attemptsInteger != null) && (::jcall(this.attemptsInteger, "intValue_0") > 0))) {
            this.weblisketSession.setAttempts_1(::jint(::jcall(this.attemptsInteger, "intValue_0") + 1));
        } else {
            this.weblisketSession.setAttempts_1(1);
        }
    }
    

    function processIfNewLogin_2(userName, password) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR)) {
                this.logUtil.putF_3(("Starting: " + userName), this, "processIfNewLogin()");
            }
            if (((((userName != null) && (::jcall(userName, "compareTo_1", ::StringUtil.getInstance_0().EMPTY_STRING) != 0)) && (password != null)) && (::jcall(password, "compareTo_1", ::StringUtil.getInstance_0().EMPTY_STRING) != 0))) {
                local login = null;
                local userEntityInterface = ::UserEntityFactory.getInstance_0();
                login = userEntityInterface.login_2(userName, password);
                if ((::jcall(login, "compareTo_1", ::GLOBALS2.staticGet_LOGINSUCCESS()) == 0)) {
                    local userInterface = userEntityInterface.getUser_1(userName);
                    if (::jcall(userInterface.isSessionValid_0(), "booleanValue_0")) {
                        this.weblisketSession.setAttempts_1(0);
                        return true;
                    }
                }
                this.nextAttempt_0();
                return false;
            }
            this.nextAttempt_0();
            return false;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "processIfNewLogin()", e);
            }
            return false;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function processInvalidation_0() {
        try {
            if (::BooleanUtil.getInstance_0().getFromString_1(this.timeout)) {
                this.invalidateSession_0();
                return true;
            }
            {
                this.weblisketSession.setTimeout_1(::BooleanFactory.getInstance_0().TRUE_STRING);
                return false;
            }
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "processInvalidation()", e);
            }
            return false;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function outputSessionInfo_0() {
        try {
            local calendar = ::Calendar.getInstance_0();
            local timeCreated = this.weblisketSession.getCreationTime_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local lastAccess = this.weblisketSession.getLastAccessedTime_0();
            stringBuffer.append_1((("Time Since Last Access: " + ::jstr(((calendar.getTimeInMillis_0() - lastAccess)))) + "<br/>\n"));
            if ((this.role != null)) {
                stringBuffer.append_1("Auth: ");
                stringBuffer.append_1(this.authenticated);
                stringBuffer.append_1(" UserName: ");
                stringBuffer.append_1(this.sessionUserName);
                stringBuffer.append_1(" Role: ");
                stringBuffer.append_1(::jcall(this.role, "toString_0"));
                stringBuffer.append_1("<br/>\n");
                stringBuffer.append_1("Time Left: ");
                stringBuffer.appendlong_1(((this.role.getSessionTimeout_0() - ((calendar.getTimeInMillis_0() - timeCreated)))));
                stringBuffer.append_1("<br/>\n");
                stringBuffer.append_1("Inactivity Time Allowed: ");
                stringBuffer.appendlong_1(this.role.getSessionTimeout_0());
                stringBuffer.append_1("<br/>\n");
                stringBuffer.append_1("Inactivity Time Allowed: ");
                stringBuffer.appendlong_1(this.role.getSessionInactivityTimeout_0());
                stringBuffer.append_1("<br/>\n");
            } else {
                stringBuffer.append_1("Role Is Not Set<br/>\n");
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            return "Error";
            } else {
                throw jcaught6;
            }
        }
    }
    

    function getRole_0() {
        return this.role;
    }
}


