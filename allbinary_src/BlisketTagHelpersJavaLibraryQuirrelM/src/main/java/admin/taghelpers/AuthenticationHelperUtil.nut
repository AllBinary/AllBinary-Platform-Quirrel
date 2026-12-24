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

::AuthenticationHelperUtil <- class(::JObject) {
    static jclassname = "AuthenticationHelperUtil";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    static jclinitstate = [0, "AuthenticationHelperUtil"];
    logUtil = null;

    function initFields_AuthenticationHelperUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_AuthenticationHelperUtil_0() {
        if (::AuthenticationHelperUtil.jclinitstate[0] != 3) ::jclinit(::AuthenticationHelperUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AuthenticationHelperUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AuthenticationHelperUtil.jclinitstate[0] != 3) {
            ::jclinit(::AuthenticationHelperUtil);
            if (!("AuthenticationHelperUtil.instance" in ::jstatic)) {
                ::jstatic["AuthenticationHelperUtil.instance"] <- null;
                ::jstatic["AuthenticationHelperUtil.instance"] <- ::AuthenticationHelperUtil().jinit_AuthenticationHelperUtil_0();
            }
        }
        return ::jstatic["AuthenticationHelperUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AuthenticationHelperUtil.jclinitstate[0] != 3) ::jclinit(::AuthenticationHelperUtil);
        ::jstatic["AuthenticationHelperUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AuthenticationHelperUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AuthenticationHelperUtil.staticGet_instance();
    }
    

    function isAuthorized_2(authenticationHelper, filePath) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
            this.logUtil.putF_3((::CommonLabels.getInstance_0().START + filePath), this, "isAuthorized()");
        }
        local endIndex = ::HttpRequestUtil.getInstance_0().getLastSeparatorIndex_1(filePath);
        local fullPath = ::AbPath().jinit_AbPath_2((::URLGLOBALS.getWebappPath_0() + ::jcall(filePath, "substring_2", 0, endIndex)), ::StringUtil.getInstance_0().EMPTY_STRING);
        local downloadFilePermissions = ::HttpFilePermissions().jinit_HttpFilePermissions_1(fullPath);
        local userRoles = downloadFilePermissions.getUserRoles_0();
        local userRole = authenticationHelper.getRole_0();
        local basicUserRole = userRole.getBasicUserRole_0();
        if (::jcall(userRoles, "contains_1", basicUserRole)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("Authorized", this, "isAuthorized()");
            }
            return true;
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Not Authorized: " + ::jcall(basicUserRole, "toString_0")), this, "isAuthorized()");
            }
            return false;
        }
    }
}


