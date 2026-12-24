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
// package org.allbinary.game.configuration

::GameOptionsFormFactory <- class(::JObject) {
    static jclassname = "GameOptionsFormFactory";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameOptionsFormFactory"];
    logUtil = null;

    function initFields_GameOptionsFormFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::GameOptionsFormFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameOptionsFormFactory);
            if (!("GameOptionsFormFactory.instance" in ::jstatic)) {
                ::jstatic["GameOptionsFormFactory.instance"] <- null;
                ::jstatic["GameOptionsFormFactory.instance"] <- ::GameOptionsFormFactory().jinit_GameOptionsFormFactory_0();
            }
        }
        return ::jstatic["GameOptionsFormFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameOptionsFormFactory.jclinitstate[0] != 3) ::jclinit(::GameOptionsFormFactory);
        ::jstatic["GameOptionsFormFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameOptionsFormFactory, ["instance"]);
    }
    

    function jinit_GameOptionsFormFactory_0() {
        if (::GameOptionsFormFactory.jclinitstate[0] != 3) ::jclinit(::GameOptionsFormFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameOptionsFormFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::GameOptionsFormFactory.staticGet_instance();
    }
    

    function init_4(commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        try {
            return ::GameOptionsForm().jinit_GameOptionsForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            return ::CommandForm.getNullCommandForm_0();
            } else {
                throw jcaught0;
            }
        }
    }
}


