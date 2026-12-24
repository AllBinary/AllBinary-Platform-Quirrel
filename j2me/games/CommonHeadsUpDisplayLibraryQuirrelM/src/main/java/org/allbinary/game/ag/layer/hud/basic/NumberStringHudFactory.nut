/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.ag.layer.hud.basic

::NumberStringHudFactory <- class(::JObject) {
    static jclassname = "NumberStringHudFactory";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic";
    static jinterfaces = " ";
    static jclinitstate = [0, "NumberStringHudFactory"];
    NULL_NUMBER_STRING_HUD = null;

    function initFields_NumberStringHudFactory() {
        this.NULL_NUMBER_STRING_HUD = this.createHud_0();
    }

    function jinit_NumberStringHudFactory_0() {
        if (::NumberStringHudFactory.jclinitstate[0] != 3) ::jclinit(::NumberStringHudFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NumberStringHudFactory();
        return this;
    }
    function staticGet_instance() {
        if (::NumberStringHudFactory.jclinitstate[0] != 3) {
            ::jclinit(::NumberStringHudFactory);
            if (!("NumberStringHudFactory.instance" in ::jstatic)) {
                ::jstatic["NumberStringHudFactory.instance"] <- null;
                ::jstatic["NumberStringHudFactory.instance"] <- ::NullUtil.getInstance_0();
            }
        }
        return ::jstatic["NumberStringHudFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::NumberStringHudFactory.jclinitstate[0] != 3) ::jclinit(::NumberStringHudFactory);
        ::jstatic["NumberStringHudFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NumberStringHudFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::NumberStringHudFactory.jclinitstate[0] != 3) ::jclinit(::NumberStringHudFactory);
        if ((::NumberStringHudFactory.staticGet_instance() == ::NullUtil.getInstance_0())) {
            ::NumberStringHudFactory.staticSet_instance(::NumberStringHudFactory().jinit_NumberStringHudFactory_0());
        }
        return ::NumberStringHudFactory.staticGet_instance();
    }
    

    function createHud_0() {
        try {
            return ::NumberStringHud().jinit_NumberStringHud_6(::StringUtil.getInstance_0().EMPTY_STRING, 9, ::BasicHudFactory.getInstance_0().ABSOLUTE, 1, 0, ::BasicColorFactory.getInstance_0().NULL_COLOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            throw ::RuntimeException().jinit_RuntimeException_0();
            } else {
                throw jcaught0;
            }
        }
    }
}


