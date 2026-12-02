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
// package org.allbinary.logic.communication.smtp.email

::NewPasswordEmail <- class(::JObject) {
    static jclassname = "NewPasswordEmail";
    static jpackage = "org.allbinary.logic.communication.smtp.email";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    abeClientInformation = null;
    userInterface = null;
    newPassword = null;

    function initFields_NewPasswordEmail() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_NewPasswordEmail_3(abeClientInformation, userInterface, newPassword) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NewPasswordEmail();
        this.abeClientInformation = abeClientInformation;
        this.userInterface = userInterface;
        this.newPassword = newPassword;
        return this;
    }
    

    function process_0() {
        this.notifyStoreAdmin_0();
        this.notifyUser_0();
    }
    

    function notifyStoreAdmin_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3("notifyStoreAdmin", this, "notifyStoreAdmin");
            }
            local emailSubject = ("New Password For User: " + this.userInterface.getUserName_0());
            local emailBody = ("New Password: " + this.newPassword);
            local basicEmailInfo = ::AdminEmailInfo().jinit_AdminEmailInfo_2(emailSubject, emailBody);
            local emailInfo = ::EmailInfo().jinit_EmailInfo_1(basicEmailInfo);
            local adminUserEmailEventHandler = ::AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.abeClientInformation, ::UserEmailEventNameData.staticGet_NEWPASSWORD());
            adminUserEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_NEWPASSWORD(), emailInfo);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "emailAdmin", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function notifyUser_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3("Email User", this, "notifyUser()");
            }
            local subject = "New Password";
            local body = ("New Password: " + this.newPassword);
            local basicEmailInfo = ::AdminEmailInfo().jinit_AdminEmailInfo_2(subject, body);
            local emailInfo = ::EmailInfo().jinit_EmailInfo_1(basicEmailInfo);
            local userEmailEventHandler = ::UserEmailEventHandlerSingletons.getInstance_0().getInstance_3(this.abeClientInformation, ::UserEmailEventNameData.staticGet_NEWPASSWORD(), this.userInterface);
            userEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_NEWPASSWORD(), emailInfo);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "notifyUser", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


