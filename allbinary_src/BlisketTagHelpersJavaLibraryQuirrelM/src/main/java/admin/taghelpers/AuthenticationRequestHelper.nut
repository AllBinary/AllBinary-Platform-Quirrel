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

::AuthenticationRequestHelper <- class(::TagHelper) {
    static jclassname = "AuthenticationRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    abeClientInformation = null;
    weblisketSession = null;
    request = null;

    function initFields_AuthenticationRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
        ;
    }
    

    // jquirrel overload: HashMap PageContext
    function jinit_AuthenticationRequestHelper_2_jo1(hashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_AuthenticationRequestHelper();
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        this.request = pageContext.getRequest_0();
        return this;
    }
    

    // jquirrel overload: HashMap HttpServletRequest
    function jinit_AuthenticationRequestHelper_2_jo2(hashMap, httpServletRequest) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_AuthenticationRequestHelper();
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, httpServletRequest);
        this.request = httpServletRequest;
        return this;
    }

    // Quirrel: Java overloads of jinit_AuthenticationRequestHelper_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_AuthenticationRequestHelper_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "HashMap PageContext")) return this.jinit_AuthenticationRequestHelper_2_jo1(jarg0, jarg1);
        return this.jinit_AuthenticationRequestHelper_2_jo2(jarg0, jarg1);
    }
    

    function generateNewPassword_0() {
        if (((this.weblisketSession != null) && (this.weblisketSession.getId_0() != null))) {
            local startIndex = ::jcall(this.weblisketSession.getId_0(), "length_0");
            if ((startIndex >= 8)) {
                return ::jcall(this.weblisketSession.getId_0(), "substring_1", ::jint(startIndex - 8));
            } else {
                throw ::Exception().jinit_Exception_1("Error Generating New Password");
            }
        } else {
            throw ::Exception().jinit_Exception_1("No Session Available For Generating New Password");
        }
    }
    

    function newPassword_0() {
        try {
            local userName = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLEUSERNAME());
            local email = this.request.getParameter_1(::UserData.staticGet_MAINEMAIL());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                this.logUtil.putF_3(("Generating New Password For: " + userName), this, "newPassword()");
            }
            local userEntityInterface = ::UserEntityFactory.getInstance_0();
            local userInterface = userEntityInterface.getUser_1(userName);
            if ((::jcall(userInterface.getMainEmail_0(), "compareTo_1", email) != 0)) {
                if (((userInterface.getSecondaryEmail_0() != null) && (::jcall(userInterface.getSecondaryEmail_0(), "compareTo_1", email) != 0))) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                        this.logUtil.putF_3("Requested Email Is Not In User Profile", this, "newPassword()");
                    }
                    return false;
                }
            }
            local newPassword = this.generateNewPassword_0();
            userInterface.setPassword_1(newPassword);
            local newPasswordHashMap = userInterface.toPasswordHashMap_0();
            ::UserEntityFactory.getInstance_0().update_2(userName, newPasswordHashMap);
            ::NewPasswordEmail().jinit_NewPasswordEmail_3(this.abeClientInformation, userInterface, newPassword).process_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                this.logUtil.putF_3(("Generated New Password For: " + userName), this, "newPassword()");
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "newPassword()", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function changePassword_0() {
        try {
            local userName = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLEUSERNAME());
            local passwordString = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLEPASSWORD());
            local newPassword = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLENEWPASSWORD());
            local newReenteredPassword = this.request.getParameter_1(::WeblisketSessionData.staticGet_REMOVABLEREENTERNEWPASSWORD());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                this.logUtil.putF_3(("Changing Password For User: " + userName), this, "changePassword()");
            }
            local password = ::Password().jinit_Password_1(newPassword);
            if (!::jcall(password.isValid_0(), "booleanValue_0")) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                    this.logUtil.putF_3("New Password Is Not Valid", this, "changePassword()");
                }
                return false;
            }
            if ((::jcall(newPassword, "compareTo_1", newReenteredPassword) != 0)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                    this.logUtil.putF_3("New Password Fields Do Not Match", this, "changePassword()");
                }
                return false;
            }
            local sessionPassword = this.weblisketSession.getPassword_0();
            local userEntityInterface = ::UserEntityFactory.getInstance_0();
            local userInterface = userEntityInterface.getUser_1(userName);
            local login = userEntityInterface.login_2(userName, passwordString);
            if ((::jcall(login, "compareTo_1", ::GLOBALS2.staticGet_LOGINSUCCESS()) == 0)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                    this.logUtil.putF_3("Authentication Successful", this, "changePassword()");
                }
                local newPasswordHashMap = password.toHashMap_1(null);
                ::UserEntityFactory.getInstance_0().update_2(userName, newPasswordHashMap);
                ::NewPasswordEmail().jinit_NewPasswordEmail_3(this.abeClientInformation, userInterface, newPassword).process_0();
                return true;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                this.logUtil.putF_3("Authentication Failed", this, "changePassword()");
            }
            return false;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4("Authentication Failed", this, "changePassword()", e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function isRoleValid_3(userName, password, roles) {
        try {
            local userEntityInterface = ::UserEntityFactory.getInstance_0();
            local userInterface = userEntityInterface.getUser_1(userName);
            if ((userInterface.getRole_0() == null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                    this.logUtil.putF_3(((("Role is null: " + ::jstr(userInterface.getRole_0())) + " Valid Roles: ") + ::jcall(roles, "toString_0")), this, "isRoleValid()");
                }
                return false;
            }
            local basicUserRoleArray = roles.toArray_0();
            local size = basicUserRoleArray.len();
            for (local index = 0; (index < size); index++) {
                local nextRole = basicUserRoleArray[index];
                if (::jcall(userInterface.getRole_0().getBasicUserRole_0(), "equals_1", nextRole)) {
                    userInterface.validateSession_1(this.weblisketSession);
                    this.request.removeAttribute_1(::WeblisketSessionData.staticGet_REMOVABLEUSERNAME());
                    this.request.removeAttribute_1(::WeblisketSessionData.staticGet_REMOVABLEPASSWORD());
                    return true;
                }
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Role is not valid: ");
                stringBuffer.append_1(::jcall(userInterface.getRole_0(), "toString_0"));
                stringBuffer.append_1(" Valid Roles: ");
                stringBuffer.append_1(::jcall(roles, "toString_0"));
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "isRoleValid()");
            }
            return false;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "isRoleValid()", e);
            }
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
}


