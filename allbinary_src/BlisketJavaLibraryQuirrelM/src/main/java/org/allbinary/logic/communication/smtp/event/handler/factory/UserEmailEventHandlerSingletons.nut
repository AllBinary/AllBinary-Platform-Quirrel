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
// package org.allbinary.logic.communication.smtp.event.handler.factory

::UserEmailEventHandlerSingletons <- class(::JObject) {
    static jclassname = "UserEmailEventHandlerSingletons";
    static jpackage = "org.allbinary.logic.communication.smtp.event.handler.factory";
    static jinterfaces = " ";
    static jclinitstate = [0, "UserEmailEventHandlerSingletons"];
    logUtil = null;
    commonStrings = null;
    userEmailEventHandlerHashMap = null;

    function initFields_UserEmailEventHandlerSingletons() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.userEmailEventHandlerHashMap = ::StdUtil.getInstance_0().createHashMap_0();
    }
    function staticGet_instance() {
        if (::UserEmailEventHandlerSingletons.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventHandlerSingletons);
            if (!("UserEmailEventHandlerSingletons.instance" in ::jstatic)) {
                ::jstatic["UserEmailEventHandlerSingletons.instance"] <- null;
                ::jstatic["UserEmailEventHandlerSingletons.instance"] <- ::UserEmailEventHandlerSingletons().jinit_UserEmailEventHandlerSingletons_0();
            }
        }
        return ::jstatic["UserEmailEventHandlerSingletons.instance"];
    }
    function staticSet_instance(value) {
        if (::UserEmailEventHandlerSingletons.jclinitstate[0] != 3) ::jclinit(::UserEmailEventHandlerSingletons);
        ::jstatic["UserEmailEventHandlerSingletons.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UserEmailEventHandlerSingletons, ["instance"]);
    }
    

    function getInstance_0() {
        return ::UserEmailEventHandlerSingletons.staticGet_instance();
    }
    

    function jinit_UserEmailEventHandlerSingletons_0() {
        if (::UserEmailEventHandlerSingletons.jclinitstate[0] != 3) ::jclinit(::UserEmailEventHandlerSingletons);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventHandlerSingletons();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function getInstance_3(abeClientInformation, userEmailEventNameData, userInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.GET_INSTANCE);
        }
        local userEmailEventHandler = this.userEmailEventHandlerHashMap.get_1(userEmailEventNameData);
        if ((userEmailEventHandler == null)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3("Creating New Named UserEmailEventHandler", this, this.commonStrings.GET_INSTANCE);
            }
            local newUserEmailEventHandler = ::UserEmailEventHandler().jinit_UserEmailEventHandler_0();
            local vector = ::EmailEventHandlerUtil.getUserEmailEventListenerVector_3(abeClientInformation, userEmailEventNameData, userInterface);
            newUserEmailEventHandler.addListener_1(vector);
            newUserEmailEventHandler.addListener_1(::LogUserEmailEventListenerModule().jinit_LogUserEmailEventListenerModule_0());
            this.userEmailEventHandlerHashMap.put_2(userEmailEventNameData, newUserEmailEventHandler);
            return newUserEmailEventHandler;
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3("Returning existing UserEmailEventHandler", this, this.commonStrings.GET_INSTANCE);
            }
            return userEmailEventHandler;
        }
    }
}


