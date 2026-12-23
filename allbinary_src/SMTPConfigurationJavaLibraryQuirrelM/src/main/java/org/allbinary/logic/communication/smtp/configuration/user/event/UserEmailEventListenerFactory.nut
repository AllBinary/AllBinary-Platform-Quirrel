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
// package org.allbinary.logic.communication.smtp.configuration.user.event

::UserEmailEventListenerFactory <- class(::JObject) {
    static jclassname = "UserEmailEventListenerFactory";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user.event";
    static jinterfaces = " ";

    function initFields_UserEmailEventListenerFactory() {
    }
    

    function jinit_UserEmailEventListenerFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventListenerFactory();
        return this;
    }
    

    function getInstance_3(abeClientInformation, userEmailEventConfigurationInterface, userInterface) {
        local params = ::jnewarray(1, null);
        local classes = ::jnewarray(1, null);
        classes[0] = "org.allbinary.business.user.UserInterface";
        params[0] = userInterface;
        return ::AbeFactory.getInstance_0().getInstance_4(abeClientInformation, userEmailEventConfigurationInterface.getEventListenerClassPath_0(), classes, params);
    }
}


