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
// package org.allbinary.logic.communication.smtp.event

::EmailEvent <- class(::EventObject) {
    static jclassname = "EmailEvent";
    static jpackage = "org.allbinary.logic.communication.smtp.event";
    static jinterfaces = " ";
    emailInfo = null;
    userEmailEventNameData = null;
    attempts = 0;

    function initFields_EmailEvent() {
        ;
        ;
        this.attempts = 0;
    }
    

    function jinit_EmailEvent_4(emailEventHandler, userEmailEventNameData, emailInfo, attempts) {
        ::EventObject.jinit_EventObject_1.call(this, emailEventHandler);
        this.initFields_EmailEvent();
        this.userEmailEventNameData = userEmailEventNameData;
        this.emailInfo = emailInfo;
        return this;
    }
    

    function getEmailInfo_0() {
        return this.emailInfo;
    }
    

    function getAttempts_0() {
        return this.attempts;
    }
    

    function setAttempts_1(attempts) {
        this.attempts = attempts;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("EmailEvent Log: \n");
        stringBuffer.append_1("Event Name: ");
        stringBuffer.append_1(::jcall(this.userEmailEventNameData, "toString_0"));
        stringBuffer.append_1(::jcall(this.getEmailInfo_0(), "toString_0"));
        stringBuffer.append_1("\nNumber of Attempts: ");
        stringBuffer.appendint_1(this.getAttempts_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


