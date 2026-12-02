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
// package org.allbinary.business.user.password

::Password <- class(::JObject) {
    static jclassname = "Password";
    static jpackage = "org.allbinary.business.user.password";
    static jinterfaces = " ";
    logUtil = null;
    password = null;

    function initFields_Password() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_Password_1(password) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Password();
        this.password = password;
        return this;
    }
    

    function set_1(value) {
        this.password = value;
    }
    

    function get_0() {
        return this.password;
    }
    

    function isValid_0() {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            local valid = true;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VALIDATION)) {
                this.logUtil.putF_3(("Password: " + this.password), this, commonStrings.IS_VALID);
            }
            if (!::StringValidationUtil.getInstance_0().isValidRequired_3(this.password, 6, ::UserData.staticGet_MAXLEN())) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VALIDATION)) {
                    this.logUtil.putF_3("Password is invalid", this, commonStrings.IS_VALID);
                }
                valid = false;
            }
            return valid;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VALIDATIONERROR)) {
                this.logUtil.put_4("Failed to validate form", "Password", commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getValidationInfo_0() {
        if (!::StringValidationUtil.getInstance_0().isValidRequired_3(this.password, 6, ::UserData.staticGet_MAXLEN())) {
            return "Please enter a Password with more than 6 characters.<br />";
        }
        local stringUtil = ::StringUtil.getInstance_0();
        return stringUtil.EMPTY_STRING;
    }
    

    function toVector_1(secret) {
        this.password = ::StringUtil.getInstance_0().getNonNull_1(this.password);
        local random = ::Random().jinit_Random_0().nextInt_1(::SuperCrypt.staticGet_KEYMAX());
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(::jcall(random, "toString_0"));
        vector.add_1(secret);
        vector.add_1(::SuperCrypt().jinit_SuperCrypt_1(random).encrypt_1(this.password));
        return vector;
    }
    

    function toHashMap_1(secret) {
        this.password = ::StringUtil.getInstance_0().getNonNull_1(this.password);
        local values = ::StdUtil.getInstance_0().createHashMap_0();
        local random = ::Random().jinit_Random_0().nextInt_1(::SuperCrypt.staticGet_KEYMAX());
        values.put_2(::EntryData.getInstance_0().ENCRYPTION, ::jcall(random, "toString_0"));
        values.put_2(::UserData.staticGet_SECRET(), secret);
        values.put_2(::UserData.staticGet_PASSWORD(), ::SuperCrypt().jinit_SuperCrypt_1(random).encrypt_1(this.password));
        return values;
    }
}


