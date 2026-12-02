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

::FileAuthenticationTag <- class(::CustomTagSupport) {
    static jclassname = "FileAuthenticationTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    attemptsInteger = null;
    weblisketSession = null;
    request = null;
    command = null;
    userName = null;
    password = null;
    newPassword = null;
    authenticated = null;
    sessionUserName = null;
    role = null;
    timeout = null;
    roles = null;

    function initFields_FileAuthenticationTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.attemptsInteger = null;
        this.weblisketSession = null;
        this.request = null;
        this.command = null;
        this.userName = null;
        this.password = null;
        this.newPassword = null;
        this.authenticated = null;
        this.sessionUserName = null;
        this.role = null;
        this.timeout = null;
        this.roles = null;
    }
    

    function jinit_FileAuthenticationTag_0() {
        ::CustomTagSupport.jinit_CustomTagSupport_0.call(this);
        this.initFields_FileAuthenticationTag();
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
    

    function makeSessionValid_2(storedRole, userName) {
        this.weblisketSession.setAuthenticated_0();
        this.weblisketSession.setRole_1(storedRole);
        this.weblisketSession.setUserName_1(userName);
        this.request.removeAttribute_1(::WeblisketSessionData.staticGet_REMOVABLEUSERNAME());
        this.request.removeAttribute_1(::WeblisketSessionData.staticGet_REMOVABLEPASSWORD());
    }
    

    function getFormData_0() {
        this.authenticated = this.weblisketSession.getAuthentication_0();
        this.sessionUserName = this.weblisketSession.getUserName_0();
        this.role = this.weblisketSession.getRole_0();
        this.attemptsInteger = this.weblisketSession.getAttempts_0();
        this.timeout = this.weblisketSession.getTimeout_0();
    }
    

    function nextAttempt_0() {
        if (((this.attemptsInteger != null) && (::jcall(this.attemptsInteger, "intValue_0") > 0))) {
            this.weblisketSession.setAttempts_1(::jint(::jcall(this.attemptsInteger, "intValue_0") + 1));
        } else {
            this.weblisketSession.setAttempts_1(1);
        }
    }
    

    function changePassword_0() {
        try {
            local userName = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLEUSERNAME());
            local password = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLEPASSWORD());
            local newPassword = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLENEWPASSWORD());
            local newReenteredPassword = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLEREENTERNEWPASSWORD());
            if ((::jcall(newPassword, "compareTo_1", newReenteredPassword) != 0)) {
                return false;
            }
            local installerInfo = ::InstallerInfo().jinit_InstallerInfo_0();
            if (installerInfo.isValid_2(userName, password)) {
                installerInfo.setPassword_1(newPassword);
                installerInfo.write_0();
                this.weblisketSession.setUserName_1(userName);
                this.weblisketSession.setPassword_1(newPassword);
                return true;
            }
            return false;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "invalidateSession()", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function invalidateSession_0() {
        try {
            this.weblisketSession.clear_0();
            return ::jcall(::TagSupport.staticGet_EVAL_BODY_INCLUDE(), "intValue_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "invalidateSession()", e);
            }
            return ::TagSupport.staticGet_SKIP_BODY();
            } else {
                throw jcaught1;
            }
        }
    }
    

    function isSessionOld_0() {
        try {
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
                    return ::jcall(true, "booleanValue_0");
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATION)) {
                    this.logUtil.putF_3("Role Is Not In Session", this, "isSessionOld()");
                }
            }
            return ::jcall(this.isRarelyUsedSession_0(), "booleanValue_0");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isSessionOld()", e);
            }
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function isRarelyUsedSession_0() {
        if ((this.role != null)) {
            local timeCreated = this.weblisketSession.getCreationTime_0();
            local lastAccess = this.weblisketSession.getLastAccessedTime_0();
            local timePassed = this.role.getSessionInactivityTimeout_0();
            local calendar = ::Calendar.getInstance_0();
            local timeFirst = (calendar.getTimeInMillis_0() - lastAccess);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATION)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Session Is Rarely Used - Timeout: ");
                stringBuffer.appendlong_1(lastAccess);
                stringBuffer.append_1(" Eval: ");
                stringBuffer.appendlong_1(timeFirst);
                stringBuffer.append_1(" > ");
                stringBuffer.appendlong_1(timePassed);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "isRarelyUsedSession()");
            }
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().AUTHENTICATION)) {
                this.logUtil.putF_3("Role Is Not In Session", this, "isRarelyUsedSession()");
            }
        }
        return false;
    }
    

    function isRoleValid_0() {
        try {
            this.makeSessionValid_2(::BasicUserRoleFactory.getInstance_0().INSTALLER, this.userName);
            return ::jcall(true, "booleanValue_0");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isRoleValid()", e);
            }
            return false;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function validRole_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Trying New login<p>");
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            local error_ = "Failed to set valid role";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "validRole()", e);
            }
            return error_;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function invalidRole_0() {
        try {
            this.weblisketSession.setAuthenticated_1(false);
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Sorry your username and password is invalid on this page.");
            stringBuffer.append_1("Trying New login<p>");
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            local error_ = "Failed to set role invalid";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "invalidRole()", e);
            }
            return error_;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function isAuthenticationSessionValid_0() {
        try {
            if (::BooleanUtil.getInstance_0().getFromString_1(this.authenticated)) {
                local size = this.roles.size_0();
                for (local index = 0; (index < size); index++) {
                    local mustBeOfRole = this.roles.get_1(index);
                    if (((this.sessionUserName != null) && ::jcall(this.role, "equals_1", mustBeOfRole))) {
                        return ::jcall(true, "booleanValue_0");
                    }
                }
                return ::jcall(false, "booleanValue_0");
            }
            return ::jcall(false, "booleanValue_0");
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isAuthenticationSessionValid()", e);
            }
            return false;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function processIfNewLogin_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.putF_3(((("Starting for User: " + this.userName) + " Attempt: ") + ::jstr(this.weblisketSession.getAttempts_0())), this, "processIfNewLogin()");
            }
            if (((((this.userName != null) && (::jcall(this.userName, "compareTo_1", ::StringUtil.getInstance_0().EMPTY_STRING) != 0)) && (this.password != null)) && (::jcall(this.password, "compareTo_1", ::StringUtil.getInstance_0().EMPTY_STRING) != 0))) {
                local login = null;
                local installerInfo = ::InstallerInfo().jinit_InstallerInfo_0();
                if (installerInfo.isValid_2(this.userName, this.password)) {
                    login = ::GLOBALS2.staticGet_LOGINSUCCESS();
                } else {
                    login = ::GLOBALS2.staticGet_LOGINFAILED();
                }
                if ((::jcall(login, "compareTo_1", ::GLOBALS2.staticGet_LOGINSUCCESS()) == 0)) {
                    this.weblisketSession.setAttempts_1(0);
                    return ::jcall(true, "booleanValue_0");
                }
                this.nextAttempt_0();
                return ::jcall(false, "booleanValue_0");
            }
            this.nextAttempt_0();
            return ::jcall(false, "booleanValue_0");
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "processIfNewLogin()", e);
            }
            return false;
            } else {
                throw jcaught7;
            }
        }
    }
    

    function processInvalidation_0() {
        try {
            if (::BooleanUtil.getInstance_0().getFromString_1(this.timeout)) {
                this.invalidateSession_0();
                return ::jcall(true, "booleanValue_0");
            }
            {
                this.weblisketSession.setTimeout_1(::BooleanFactory.getInstance_0().TRUE_STRING);
                return ::jcall(false, "booleanValue_0");
            }
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isSetToInvalidate()", e);
            }
            return false;
            } else {
                throw jcaught8;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            local stringUtil = ::StringUtil.getInstance_0();
            this.request = this.pageContext.getRequest_0();
            this.weblisketSession = ::BasicWeblisketSession().jinit_BasicWeblisketSession_1(this.pageContext);
            this.getFormData_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3("Started", this, this.tagStrings.DO_START_TAG);
            }
            if ((this.command != null)) {
                if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_CHANGEPASSWORD()) == 0)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                        this.logUtil.putF_3("Change Password", this, this.tagStrings.DO_START_TAG);
                    }
                    if (!this.changePassword_0()) {
                        this.pageContext.getOut_0().print_1("Password Change Attempt Failed.<p>");
                        return ::jinheritedstatic(::FileAuthenticationTag, "EVAL_BODY_INCLUDE");
                    } else {
                        this.pageContext.getOut_0().print_1("Password Changed Successfully.<p>");
                        return ::jinheritedstatic(::FileAuthenticationTag, "SKIP_BODY");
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
                                return ::jinheritedstatic(::FileAuthenticationTag, "EVAL_BODY_INCLUDE");
                            } else {
                                return ::jinheritedstatic(::FileAuthenticationTag, "SKIP_BODY");
                            }
                        } else {
                            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                                this.logUtil.putF_3("Role is not valid - Processing new login", this, this.tagStrings.DO_START_TAG);
                            }
                            this.pageContext.getOut_0().print_1(this.invalidRole_0());
                            if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_PROCESSBODYIFAUTHENTICATED()) == 0)) {
                                return ::jinheritedstatic(::FileAuthenticationTag, "SKIP_BODY");
                            } else {
                                return ::jinheritedstatic(::FileAuthenticationTag, "EVAL_BODY_INCLUDE");
                            }
                        }
                    } else {
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                            this.logUtil.putF_3("Invalid Login", this, this.tagStrings.DO_START_TAG);
                        }
                        if (((((this.userName != null) && (::jcall(this.userName, "compareTo_1", ::StringUtil.getInstance_0().EMPTY_STRING) != 0)) && (this.password != null)) && (::jcall(this.password, "compareTo_1", ::StringUtil.getInstance_0().EMPTY_STRING) != 0))) {
                            this.pageContext.getOut_0().print_1("Sorry your username and/or password is invalid.<p>");
                        }
                    }
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                        stringBuffer.append_1("Major authentication error - userName: ");
                        stringBuffer.append_1(this.userName);
                        stringBuffer.append_1(" Password: ");
                        stringBuffer.append_1(this.password);
                        stringBuffer.append_1(" Command: ");
                        stringBuffer.append_1(this.command);
                        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.tagStrings.DO_START_TAG);
                    }
                    if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_PROCESSBODYIFAUTHENTICATED()) == 0)) {
                        return ::TagSupport.staticGet_SKIP_BODY();
                    } else {
                        return ::TagSupport.staticGet_EVAL_BODY_INCLUDE();
                    }
                }
            }
            return ::jinheritedstatic(::FileAuthenticationTag, "SKIP_BODY");
        } catch (jcaught9v) {
            local jcaught9 = ::jcatch(jcaught9v);
            if (::jinstanceof(jcaught9, "LicensingException")) {
                local e = jcaught9;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::FileAuthenticationTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught9, "Exception")) {
                local e = jcaught9;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::FileAuthenticationTag, "SKIP_BODY");
            } else {
                throw jcaught9;
            }
        }
    }
}


