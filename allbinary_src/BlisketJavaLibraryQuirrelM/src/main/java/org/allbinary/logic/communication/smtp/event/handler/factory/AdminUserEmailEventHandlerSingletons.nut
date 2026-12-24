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

::AdminUserEmailEventHandlerSingletons <- class(::JObject) {
    static jclassname = "AdminUserEmailEventHandlerSingletons";
    static jpackage = "org.allbinary.logic.communication.smtp.event.handler.factory";
    static jinterfaces = " ";
    static jclinitstate = [0, "AdminUserEmailEventHandlerSingletons"];
    logUtil = null;
    commonStrings = null;
    userEmailEventHandlerHashMap = null;

    function initFields_AdminUserEmailEventHandlerSingletons() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.userEmailEventHandlerHashMap = ::StdUtil.getInstance_0().createHashMap_0();
    }
    function staticGet_instance() {
        if (::AdminUserEmailEventHandlerSingletons.jclinitstate[0] != 3) {
            ::jclinit(::AdminUserEmailEventHandlerSingletons);
            if (!("AdminUserEmailEventHandlerSingletons.instance" in ::jstatic)) {
                ::jstatic["AdminUserEmailEventHandlerSingletons.instance"] <- null;
                ::jstatic["AdminUserEmailEventHandlerSingletons.instance"] <- ::AdminUserEmailEventHandlerSingletons().jinit_AdminUserEmailEventHandlerSingletons_0();
            }
        }
        return ::jstatic["AdminUserEmailEventHandlerSingletons.instance"];
    }
    function staticSet_instance(value) {
        if (::AdminUserEmailEventHandlerSingletons.jclinitstate[0] != 3) ::jclinit(::AdminUserEmailEventHandlerSingletons);
        ::jstatic["AdminUserEmailEventHandlerSingletons.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AdminUserEmailEventHandlerSingletons, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AdminUserEmailEventHandlerSingletons.staticGet_instance();
    }
    

    function jinit_AdminUserEmailEventHandlerSingletons_0() {
        if (::AdminUserEmailEventHandlerSingletons.jclinitstate[0] != 3) ::jclinit(::AdminUserEmailEventHandlerSingletons);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdminUserEmailEventHandlerSingletons();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function getInstance_2(abeClientInformation, userEmailEventNameData) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.GET_INSTANCE);
        }
        local userEmailEventHandler = this.userEmailEventHandlerHashMap.get_1(userEmailEventNameData);
        if ((userEmailEventHandler == null)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3("Creating New Named UserEmailEventHandler", this, this.commonStrings.GET_INSTANCE);
            }
            local userVector = ::UserEntityFactory.getInstance_0().getAdministrators_0();
            local newUserEmailEventHandler = ::EmailEventHandlerUtil.getInstance_0().getEventHandler_3(abeClientInformation, userEmailEventNameData, userVector);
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


