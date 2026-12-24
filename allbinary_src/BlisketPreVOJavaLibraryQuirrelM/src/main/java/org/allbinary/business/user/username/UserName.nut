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
// package org.allbinary.business.user.username

::UserName <- class(::JObject) {
    static jclassname = "UserName";
    static jpackage = "org.allbinary.business.user.username";
    static jinterfaces = " ";
    static jclinitstate = [0, "UserName"];
    logUtil = null;
    userName = null;

    function initFields_UserName() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    function staticGet_instance() {
        if (::UserName.jclinitstate[0] != 3) {
            ::jclinit(::UserName);
            if (!("UserName.instance" in ::jstatic)) {
                ::jstatic["UserName.instance"] <- null;
                ::jstatic["UserName.instance"] <- ::UserName().jinit_UserName_0();
            }
        }
        return ::jstatic["UserName.instance"];
    }
    function staticSet_instance(value) {
        if (::UserName.jclinitstate[0] != 3) ::jclinit(::UserName);
        ::jstatic["UserName.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UserName, ["instance"]);
    }
    

    function getInstance_0() {
        return ::UserName.staticGet_instance();
    }
    

    function jinit_UserName_0() {
        if (::UserName.jclinitstate[0] != 3) ::jclinit(::UserName);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserName();
        return this;
    }
    

    function jinit_UserName_1(hashMap) {
        if (::UserName.jclinitstate[0] != 3) ::jclinit(::UserName);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserName();
        this.userName = hashMap.get_1(::UserData.staticGet_USERNAME());
        return this;
    }
    

    function isValid_0() {
        try {
            return this.isValid_1(this.userName);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to validate form", this, "isUserNameValid()", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function get_0() {
        return this.userName;
    }
    

    function isValid_1(aUserName) {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            local booleanFactory = ::BooleanFactory.getInstance_0();
            local valid = booleanFactory.TRUE;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VALIDATION)) {
                this.logUtil.putF_3(("UserName: " + aUserName), this, commonStrings.IS_VALID);
            }
            if (!::StringValidationUtil.getInstance_0().isValidRequired_3(aUserName, 5, ::UserData.staticGet_MAXLEN())) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VALIDATION)) {
                    this.logUtil.putF_3("UserName is invalid", this, commonStrings.IS_VALID);
                }
                valid = booleanFactory.FALSE;
            }
            return valid;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to validate form", this, commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getValidationInfo_1(aUserName) {
        if (::UserName.jclinitstate[0] != 3) ::jclinit(::UserName);
        if (!::StringValidationUtil.getInstance_0().isValidRequired_3(aUserName, 5, ::UserData.staticGet_MAXLEN())) {
            return "Please enter a User Name with more than 5 characters.<br/>";
        }
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
}


