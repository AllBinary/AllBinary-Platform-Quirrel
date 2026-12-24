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
// package org.allbinary.media.audio

::AllBinaryMediaManagerShutdown <- class(::JObject) {
    static jclassname = "AllBinaryMediaManagerShutdown";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "AllBinaryMediaManagerShutdown"];

    function initFields_AllBinaryMediaManagerShutdown() {
    }

    function jinit_AllBinaryMediaManagerShutdown_0() {
        if (::AllBinaryMediaManagerShutdown.jclinitstate[0] != 3) ::jclinit(::AllBinaryMediaManagerShutdown);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryMediaManagerShutdown();
        return this;
    }
    function staticGet_instance() {
        if (::AllBinaryMediaManagerShutdown.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryMediaManagerShutdown);
            if (!("AllBinaryMediaManagerShutdown.instance" in ::jstatic)) {
                ::jstatic["AllBinaryMediaManagerShutdown.instance"] <- null;
                ::jstatic["AllBinaryMediaManagerShutdown.instance"] <- ::AllBinaryMediaManagerShutdown().jinit_AllBinaryMediaManagerShutdown_0();
            }
        }
        return ::jstatic["AllBinaryMediaManagerShutdown.instance"];
    }
    function staticSet_instance(value) {
        if (::AllBinaryMediaManagerShutdown.jclinitstate[0] != 3) ::jclinit(::AllBinaryMediaManagerShutdown);
        ::jstatic["AllBinaryMediaManagerShutdown.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinaryMediaManagerShutdown, ["instance"]);
    }
    

    function shutdown_1(soundsFactoryInterface) {
        if (::AllBinaryMediaManagerShutdown.jclinitstate[0] != 3) ::jclinit(::AllBinaryMediaManagerShutdown);
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        logUtil.putF_3(commonStrings.START, ::AllBinaryMediaManagerShutdown.staticGet_instance(), "shutdown");
        ::AllBinaryMediaManager.shutdown_1(soundsFactoryInterface);
    }
}


