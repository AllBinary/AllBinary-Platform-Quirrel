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
// package org.allbinary.logic.communication.smtp.event.modules.log

::LogUserEmailEventListenerModule <- class(::JObject) {
    static jclassname = "LogUserEmailEventListenerModule";
    static jpackage = "org.allbinary.logic.communication.smtp.event.modules.log";
    static jinterfaces = " UserEmailEventListenerInterface ";
    logUtil = null;

    function initFields_LogUserEmailEventListenerModule() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_LogUserEmailEventListenerModule_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogUserEmailEventListenerModule();
        return this;
    }
    

    function onEmailSendRequest_1(userEmailInfoEvent) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            local message = ("Logging EmailEvent - Temporary Listener for debugging.\n\n" + ::jcall(userEmailInfoEvent, "toString_0"));
            this.logUtil.putF_3(message, this, "onEmailSendRequest");
        }
    }
}


