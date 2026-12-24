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

::InGameOptionsFormFactory <- class(::JObject) {
    static jclassname = "InGameOptionsFormFactory";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "InGameOptionsFormFactory"];
    logUtil = null;
    SINGLETON = null;

    function initFields_InGameOptionsFormFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.SINGLETON = ::CommandForm.getNullCommandForm_0();
    }

    function jinit_InGameOptionsFormFactory_0() {
        if (::InGameOptionsFormFactory.jclinitstate[0] != 3) ::jclinit(::InGameOptionsFormFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InGameOptionsFormFactory();
        return this;
    }
    function staticGet_instance() {
        if (::InGameOptionsFormFactory.jclinitstate[0] != 3) {
            ::jclinit(::InGameOptionsFormFactory);
            if (!("InGameOptionsFormFactory.instance" in ::jstatic)) {
                ::jstatic["InGameOptionsFormFactory.instance"] <- null;
                ::jstatic["InGameOptionsFormFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["InGameOptionsFormFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::InGameOptionsFormFactory.jclinitstate[0] != 3) ::jclinit(::InGameOptionsFormFactory);
        ::jstatic["InGameOptionsFormFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InGameOptionsFormFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::InGameOptionsFormFactory.jclinitstate[0] != 3) ::jclinit(::InGameOptionsFormFactory);
        if ((::InGameOptionsFormFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::InGameOptionsFormFactory.staticSet_instance(::InGameOptionsFormFactory().jinit_InGameOptionsFormFactory_0());
        }
        return ::InGameOptionsFormFactory.staticGet_instance();
    }
    

    function init_5(commandListener, initInterface, title, backgrounBasicColor, foregroundBasicColor) {
        try {
            if ((this.SINGLETON == ::CommandForm.getNullCommandForm_0())) {
                initInterface.init_0();
                this.SINGLETON = ::InGameOptionsForm().jinit_InGameOptionsForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function get_0() {
        return this.SINGLETON;
    }
}


