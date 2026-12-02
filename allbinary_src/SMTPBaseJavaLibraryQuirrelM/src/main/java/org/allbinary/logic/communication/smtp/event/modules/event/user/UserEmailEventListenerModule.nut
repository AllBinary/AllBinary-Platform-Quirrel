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
// package org.allbinary.logic.communication.smtp.event.modules.event.user

::UserEmailEventListenerModule <- class(::JObject) {
    static jclassname = "UserEmailEventListenerModule";
    static jpackage = "org.allbinary.logic.communication.smtp.event.modules.event.user";
    static jinterfaces = " UserEmailEventListenerInterface ";
    logUtil = null;
    userInterface = null;

    function initFields_UserEmailEventListenerModule() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_UserEmailEventListenerModule_1(userInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventListenerModule();
        this.userInterface = userInterface;
        return this;
    }
    

    function onEmailSendFailure_1(emailEvent) {
        local to = this.userInterface.getSecondaryEmail_0();
        local email = ::BasicEmail().jinit_BasicEmail_2(emailEvent.getEmailInfo_0(), to);
        ::EmailQueueFactory.getInstance_0().offer_1(email.getEmail_0());
    }
    

    function onEmailSendRequest_1(emailEvent) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(("Add Email To Que For Sending: " + ::jcall(emailEvent, "toString_0")), this, "onEmailSendRequest");
        }
        local to = this.userInterface.getMainEmail_0();
        local email = ::BasicEmail().jinit_BasicEmail_2(emailEvent.getEmailInfo_0(), to);
        ::EmailQueueFactory.getInstance_0().offer_1(email.getEmail_0());
    }
}


