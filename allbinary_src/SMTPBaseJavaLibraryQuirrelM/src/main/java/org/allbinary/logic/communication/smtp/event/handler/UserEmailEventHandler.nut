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
// package org.allbinary.logic.communication.smtp.event.handler

::UserEmailEventHandler <- class(::JObject) {
    static jclassname = "UserEmailEventHandler";
    static jpackage = "org.allbinary.logic.communication.smtp.event.handler";
    static jinterfaces = " ";
    emailVector = null;
    emailInfo = null;
    userEmailEventNameData = null;

    function initFields_UserEmailEventHandler() {
        ;
        this.emailInfo = null;
        this.userEmailEventNameData = null;
    }
    

    function jinit_UserEmailEventHandler_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventHandler();
        this.emailVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function receiveEmailInfo_2(userEmailEventNameData, emailInfo) {
        this.userEmailEventNameData = userEmailEventNameData;
        this.emailInfo = emailInfo;
        this.fireEmailEvent_0();
    }
    

    // jquirrel overload: BasicArrayList
    function addListener_1_jo1(vector) {
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local userEmailEventListenerInterface = vector.get_1(index);
            this.addListener_1(userEmailEventListenerInterface);
        }
    }
    

    // jquirrel overload: UserEmailEventListenerInterface
    function addListener_1_jo2(emailEventListenerInterface) {
        this.emailVector.add_1(emailEventListenerInterface);
    }

    // Quirrel: Java overloads of addListener_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function addListener_1(jarg0) {
        if (::jquirreloverload([jarg0], "BasicArrayList")) return this.addListener_1_jo1(jarg0);
        return this.addListener_1_jo2(jarg0);
    }
    

    function removeListener_1(emailEventListenerInterface) {
        this.emailVector.remove_1(emailEventListenerInterface);
    }
    

    function fireEmailEvent_0() {
        local emailEvent = ::EmailEvent().jinit_EmailEvent_4(this, this.userEmailEventNameData, this.emailInfo, 0);
        local size = this.emailVector.size_0();
        for (local index = 0; (index < size); index++) {
            local emailEventListenerInterface = this.emailVector.get_1(index);
            emailEventListenerInterface.onEmailSendRequest_1(emailEvent);
        }
    }
}


