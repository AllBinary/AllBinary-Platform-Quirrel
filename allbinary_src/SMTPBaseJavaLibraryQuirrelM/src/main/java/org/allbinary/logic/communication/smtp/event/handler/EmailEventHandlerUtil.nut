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

::EmailEventHandlerUtil <- class(::JObject) {
    static jclassname = "EmailEventHandlerUtil";
    static jpackage = "org.allbinary.logic.communication.smtp.event.handler";
    static jinterfaces = " ";
    static jclinitstate = [0, "EmailEventHandlerUtil"];
    logUtil = null;

    function initFields_EmailEventHandlerUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::EmailEventHandlerUtil.jclinitstate[0] != 3) {
            ::jclinit(::EmailEventHandlerUtil);
            if (!("EmailEventHandlerUtil.instance" in ::jstatic)) {
                ::jstatic["EmailEventHandlerUtil.instance"] <- null;
                ::jstatic["EmailEventHandlerUtil.instance"] <- ::EmailEventHandlerUtil().jinit_EmailEventHandlerUtil_0();
            }
        }
        return ::jstatic["EmailEventHandlerUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::EmailEventHandlerUtil.jclinitstate[0] != 3) ::jclinit(::EmailEventHandlerUtil);
        ::jstatic["EmailEventHandlerUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::EmailEventHandlerUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::EmailEventHandlerUtil.staticGet_instance();
    }
    

    function jinit_EmailEventHandlerUtil_0() {
        if (::EmailEventHandlerUtil.jclinitstate[0] != 3) ::jclinit(::EmailEventHandlerUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailEventHandlerUtil();
        return this;
    }
    

    function getEventHandler_3(abeClientInformation, userEmailEventNameData, userVector) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Returning UserEmailEventHandler for ");
            stringBuffer.appendint_1(userVector.size_0());
            stringBuffer.append_1(" users.");
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "getEventHandler");
        }
        local userEmailEventHandler = ::UserEmailEventHandler().jinit_UserEmailEventHandler_0();
        userEmailEventHandler.addListener_1(::LogUserEmailEventListenerModule().jinit_LogUserEmailEventListenerModule_0());
        local size = userVector.size_0();
        for (local index = 0; (index < size); index++) {
            local userInterface = userVector.get_1(index);
            local vector = ::EmailEventHandlerUtil.getUserEmailEventListenerVector_3(abeClientInformation, userEmailEventNameData, userInterface);
            userEmailEventHandler.addListener_1(vector);
        }
        return userEmailEventHandler;
    }
    

    function getUserEmailEventListenerVector_3(abeClientInformation, userEmailEventNameData, userInterface) {
        if (::EmailEventHandlerUtil.jclinitstate[0] != 3) ::jclinit(::EmailEventHandlerUtil);
        local userConfigurationInterface = userInterface.getUserConfigurationInterface_0();
        local userEmailConfigurationInterface = userConfigurationInterface.getUserEmailConfigurationInterface_0();
        local userEmailEventsConfigurationInterface = userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface_0();
        local userEmailEventListenerInterface = userEmailEventsConfigurationInterface.getEventListener_3(abeClientInformation, userEmailEventNameData, userInterface);
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(userEmailEventListenerInterface);
        return vector;
    }
}


