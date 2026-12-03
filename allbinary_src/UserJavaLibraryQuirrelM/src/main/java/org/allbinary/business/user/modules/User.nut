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
// package org.allbinary.business.user.modules

::User <- class(::JObject) {
    static jclassname = "User";
    static jpackage = "org.allbinary.business.user.modules";
    static jinterfaces = " UserInterface ";
    logUtil = null;
    userName = null;
    prefixName = null;
    firstName = null;
    lastName = null;
    middleName = null;
    suffixName = null;
    company = null;
    positionAtCompany = null;
    mainEmail = null;
    secondaryEmail = null;
    homePhone = null;
    cellPhone = null;
    workPhone = null;
    otherContact = null;
    electronicDevice = null;
    fax = null;
    role = null;
    encryption = null;
    secret = null;
    password = null;
    enable = null;
    permissions = null;
    userConfigurationInterface = null;

    function initFields_User() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.userName = null;
        this.prefixName = null;
        this.firstName = null;
        this.lastName = null;
        this.middleName = null;
        this.suffixName = null;
        this.company = null;
        this.positionAtCompany = null;
        this.mainEmail = null;
        this.secondaryEmail = null;
        this.homePhone = null;
        this.cellPhone = null;
        this.workPhone = null;
        this.otherContact = null;
        this.electronicDevice = null;
        this.fax = null;
        this.role = null;
        this.encryption = null;
        this.secret = null;
        ;
        this.enable = null;
        this.permissions = null;
        ;
    }
    

    function jinit_User_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_User();
        this.userConfigurationInterface = ::UserConfigurationInterfaceFactory.getInstance_0();
        this.password = ::Password().jinit_Password_1(::StringUtil.getInstance_0().EMPTY_STRING);
        return this;
    }
    

    // jquirrel overload: HttpServletRequest
    function jinit_User_1_jo1(request) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_User();
        this.getFormData_1(::RequestParams().jinit_RequestParams_1(request).toHashMap_0());
        this.userConfigurationInterface = ::UserConfigurationInterfaceFactory.getInstance_1(this.getRole_0());
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_User_1_jo2(userHashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_User();
        this.getFormData_1(userHashMap);
        this.userConfigurationInterface = ::UserConfigurationInterfaceFactory.getInstance_1(this.getRole_0());
        return this;
    }

    // Quirrel: Java overloads of jinit_User_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_User_1(jarg0) {
        if (::jquirreloverload([jarg0], "HttpServletRequest")) return this.jinit_User_1_jo1(jarg0);
        return this.jinit_User_1_jo2(jarg0);
    }
    

    function getFormData_1(userHashMap) {
        this.userName = ::UserName().jinit_UserName_1(userHashMap).get_0();
        local stringUtil = ::StringUtil.getInstance_0();
        local passwordString = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_PASSWORD()));
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if ((::jcall(stringValidationUtil, "isEmpty_1", this.userName) && ::jcall(stringValidationUtil, "isEmpty_1", passwordString))) {
            this.userName = stringUtil.getNonNull_1(userHashMap.get_1(::WeblisketSessionData.staticGet_REMOVABLEUSERNAME()));
            passwordString = stringUtil.getNonNull_1(userHashMap.get_1(::WeblisketSessionData.staticGet_REMOVABLEPASSWORD()));
        }
        local encryption = stringUtil.getNonNull_1(userHashMap.get_1(::EntryData.getInstance_0().ENCRYPTION));
        local secret = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_SECRET()));
        this.password = ::Password().jinit_Password_1(passwordString);
        this.prefixName = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_PREFIXNAME()));
        this.firstName = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_FIRSTNAME()));
        this.lastName = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_LASTNAME()));
        this.middleName = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_MIDDLENAME()));
        this.suffixName = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_SUFFIXNAME()));
        this.company = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_COMPANY()));
        this.positionAtCompany = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_POSITIONATCOMPANY()));
        this.mainEmail = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_MAINEMAIL()));
        this.secondaryEmail = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_SECONDARYEMAIL()));
        this.homePhone = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_HOMEPHONE()));
        this.cellPhone = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_CELLPHONE()));
        this.workPhone = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_WORKPHONE()));
        this.otherContact = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_OTHERCONTACT()));
        this.electronicDevice = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_ELECTRONICDEVICE()));
        this.fax = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_FAX()));
        this.role = ::UserRoleB.getRole_1(userHashMap.get_1(::jcall(::UserRoleData.staticGet_NAME(), "toString_0")));
        this.permissions = stringUtil.getNonNull_1(userHashMap.get_1(::UserData.staticGet_PERMISSIONS()));
        if ((!::jcall(stringValidationUtil, "isEmpty_1", this.permissions) && (::jcall(this.permissions, "compareTo_1", ::StoreFrontData.getInstance_0().NAME) == 0))) {
            this.permissions = stringUtil.getNonNull_1(userHashMap.get_1(::StoreFrontData.getInstance_0().NAME));
        } else if ((this.permissions == null)) {
            this.permissions = "No Permissions";
        }
        this.enable = stringUtil.getNonNull_1(userHashMap.get_1(::EntryData.getInstance_0().ENABLE));
    }
    

    function isValid_0() {
        try {
            local valid = true;
            if (!::jcall(::UserName.getInstance_0().isValid_1(this.userName), "booleanValue_0")) {
                valid = false;
            }
            if (!::jcall(this.password.isValid_0(), "booleanValue_0")) {
                valid = false;
            }
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            if (!stringValidationUtil.isValidRequired_3(this.firstName, 1, ::UserData.staticGet_MAXLEN())) {
                valid = false;
            }
            if (!stringValidationUtil.isValidRequired_3(this.lastName, 1, ::UserData.staticGet_MAXLEN())) {
                valid = false;
            }
            if ((!stringValidationUtil.isValidRequired_3(this.mainEmail, 1, ::UserData.staticGet_MAXLEN()) || (::jcall(this.mainEmail, "indexOf_1", "@") == ::jint(-1)))) {
                valid = false;
            }
            return valid;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VALIDATIONERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4("Failed to validate form", this, commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function validationInfo_0() {
        try {
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::UserName.getValidationInfo_1(this.userName));
            stringBuffer.append_1(this.password.getValidationInfo_0());
            if (!stringValidationUtil.isValidRequired_3(this.firstName, 1, ::UserData.staticGet_MAXLEN())) {
                stringBuffer.append_1("Please enter a valid First Name.<br />");
            }
            if (!stringValidationUtil.isValidRequired_3(this.lastName, 1, ::UserData.staticGet_MAXLEN())) {
                stringBuffer.append_1("Please enter a valid Last Name.<br />");
            }
            if ((!stringValidationUtil.isValidRequired_3(this.mainEmail, 1, ::UserData.staticGet_MAXLEN()) || (::jcall(this.mainEmail, "indexOf_1", "@") == ::jint(-1)))) {
                stringBuffer.append_1("Please enter a valid email address.<br />");
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
            } else {
                throw jcaught1;
            }
        }
    }
    

    function setUserName_1(value) {
        this.userName = value;
    }
    

    function setPrefixName_1(value) {
        this.prefixName = value;
    }
    

    function setFirstName_1(value) {
        this.firstName = value;
    }
    

    function setLastName_1(value) {
        this.lastName = value;
    }
    

    function setMiddleName_1(value) {
        this.middleName = value;
    }
    

    function setSuffixName_1(value) {
        this.suffixName = value;
    }
    

    function setCompany_1(value) {
        this.company = value;
    }
    

    function setPositionAtCompany_1(value) {
        this.positionAtCompany = value;
    }
    

    function setMainEmail_1(value) {
        this.mainEmail = value;
    }
    

    function setSecondaryEmail_1(value) {
        this.secondaryEmail = value;
    }
    

    function setHomePhone_1(value) {
        this.homePhone = value;
    }
    

    function setCellPhone_1(value) {
        this.cellPhone = value;
    }
    

    function setWorkPhone_1(value) {
        this.workPhone = value;
    }
    

    function setOtherContact_1(value) {
        this.otherContact = value;
    }
    

    function setElectronicContact_1(value) {
        this.electronicDevice = value;
    }
    

    function setFax_1(value) {
        this.fax = value;
    }
    

    function setRole_1(role) {
        this.role = role;
    }
    

    function setPermissions_1(value) {
        this.permissions = value;
    }
    

    function setEncryption_1(value) {
        this.encryption = value;
    }
    

    function setSecret_1(value) {
        this.secret = value;
    }
    

    function setPassword_1(value) {
        this.password.set_1(value);
    }
    

    function enable_0() {
        this.setEnable_1("Yes");
    }
    

    function disable_0() {
        this.setEnable_1("No");
    }
    

    function setEnable_1(enable) {
        this.enable = enable;
    }
    

    function getUserName_0() {
        return this.userName;
    }
    

    function getPrefixName_0() {
        return this.prefixName;
    }
    

    function getFirstName_0() {
        return this.firstName;
    }
    

    function getLastName_0() {
        return this.lastName;
    }
    

    function getMiddleName_0() {
        return this.middleName;
    }
    

    function getSuffixName_0() {
        return this.suffixName;
    }
    

    function getCompany_0() {
        return this.company;
    }
    

    function getPositionAtCompany_0() {
        return this.positionAtCompany;
    }
    

    function getMainEmail_0() {
        return this.mainEmail;
    }
    

    function getSecondaryEmail_0() {
        return this.secondaryEmail;
    }
    

    function getHomePhone_0() {
        return this.homePhone;
    }
    

    function getCellPhone_0() {
        return this.cellPhone;
    }
    

    function getWorkPhone_0() {
        return this.workPhone;
    }
    

    function getOtherContact_0() {
        return this.otherContact;
    }
    

    function getElectronicContact_0() {
        return this.electronicDevice;
    }
    

    function getFax_0() {
        return this.fax;
    }
    

    function getRole_0() {
        return this.role;
    }
    

    function getPermissions_0() {
        return this.permissions;
    }
    

    function getEncryption_0() {
        return this.encryption;
    }
    

    function getSecret_0() {
        return this.secret;
    }
    

    function getPassword_0() {
        return this.password.get_0();
    }
    

    function toVector_0() {
        local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
        values.add_1(this.userName);
        values.add_1(this.prefixName);
        values.add_1(this.firstName);
        values.add_1(this.lastName);
        values.add_1(this.middleName);
        values.add_1(this.suffixName);
        values.add_1(this.company);
        values.add_1(this.positionAtCompany);
        values.add_1(this.mainEmail);
        values.add_1(this.secondaryEmail);
        values.add_1(this.homePhone);
        values.add_1(this.cellPhone);
        values.add_1(this.workPhone);
        values.add_1(this.otherContact);
        values.add_1(this.electronicDevice);
        values.add_1(this.fax);
        values.add_1(::jcall(this.getRole_0(), "toString_0"));
        local userConfigurationDomDocumentMapping = ::UserConfigurationDomDocumentMapping().jinit_UserConfigurationDomDocumentMapping_1(this.getUserConfigurationInterface_0());
        values.add_1(userConfigurationDomDocumentMapping.toDomDocumentString_0());
        values.add_1(this.permissions);
        values.addAllList_1(this.password.toVector_1(this.secret));
        values.add_1(this.enable);
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        values.add_1(time);
        values.add_1(time);
        return values;
    }
    

    function toHashMap_0() {
        local values = ::StdUtil.getInstance_0().createHashMap_0();
        values.put_2(::UserData.staticGet_USERNAME(), this.userName);
        values.put_2(::UserData.staticGet_PREFIXNAME(), this.prefixName);
        values.put_2(::UserData.staticGet_FIRSTNAME(), this.firstName);
        values.put_2(::UserData.staticGet_LASTNAME(), this.lastName);
        values.put_2(::UserData.staticGet_MIDDLENAME(), this.middleName);
        values.put_2(::UserData.staticGet_SUFFIXNAME(), this.suffixName);
        values.put_2(::UserData.staticGet_COMPANY(), this.company);
        values.put_2(::UserData.staticGet_POSITIONATCOMPANY(), this.positionAtCompany);
        values.put_2(::UserData.staticGet_MAINEMAIL(), this.mainEmail);
        values.put_2(::UserData.staticGet_SECONDARYEMAIL(), this.secondaryEmail);
        values.put_2(::UserData.staticGet_HOMEPHONE(), this.homePhone);
        values.put_2(::UserData.staticGet_CELLPHONE(), this.cellPhone);
        values.put_2(::UserData.staticGet_WORKPHONE(), this.workPhone);
        values.put_2(::UserData.staticGet_OTHERCONTACT(), this.otherContact);
        values.put_2(::UserData.staticGet_ELECTRONICDEVICE(), this.electronicDevice);
        values.put_2(::UserData.staticGet_FAX(), this.fax);
        if ((this.getRole_0() != null)) {
            values.put_2(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"), ::jcall(this.getRole_0(), "toString_0"));
        }
        local userConfigurationDomDocumentMapping = ::UserConfigurationDomDocumentMapping().jinit_UserConfigurationDomDocumentMapping_1(this.getUserConfigurationInterface_0());
        values.put_2(::UserData.staticGet_CONFIGURATION(), userConfigurationDomDocumentMapping.toDomDocumentString_0());
        values.put_2(::UserData.staticGet_PERMISSIONS(), this.permissions);
        values.putAll_1(this.password.toHashMap_1(this.secret));
        values.put_2(::EntryData.getInstance_0().ENABLE, this.enable);
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        values.put_2(::EntryData.getInstance_0().LASTMODIFIED, time);
        return values;
    }
    

    function toPasswordHashMap_0() {
        return this.password.toHashMap_1(this.secret);
    }
    

    function validateSession_1(weblisketSession) {
        weblisketSession.setAuthenticated_0();
        weblisketSession.setRole_1(this.getRole_0());
        weblisketSession.setUserName_1(this.getUserName_0());
    }
    

    function updateSession_1(weblisketSession) {
    }
    

    function isSessionValid_0() {
        return true;
    }
    

    function getKey_0() {
        return this.userName;
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function getUserConfigurationInterface_0() {
        return this.userConfigurationInterface;
    }
    

    function setUserConfigurationInterface_1(userConfigurationInterface) {
        this.userConfigurationInterface = userConfigurationInterface;
    }
}


