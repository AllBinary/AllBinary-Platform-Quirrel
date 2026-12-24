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
// package org.allbinary.game.input

::PlatformInputMappingFactory <- class(::JObject) {
    static jclassname = "PlatformInputMappingFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlatformInputMappingFactory"];
    logUtil = null;
    inputToGameKeyMapping = null;

    function initFields_PlatformInputMappingFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.inputToGameKeyMapping = ::PersistentInputMapping.getNullInstance_0();
    }

    function jinit_PlatformInputMappingFactory_0() {
        if (::PlatformInputMappingFactory.jclinitstate[0] != 3) ::jclinit(::PlatformInputMappingFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformInputMappingFactory();
        return this;
    }
    function staticGet_instance() {
        if (::PlatformInputMappingFactory.jclinitstate[0] != 3) {
            ::jclinit(::PlatformInputMappingFactory);
            if (!("PlatformInputMappingFactory.instance" in ::jstatic)) {
                ::jstatic["PlatformInputMappingFactory.instance"] <- null;
                ::jstatic["PlatformInputMappingFactory.instance"] <- ::PlatformInputMappingFactory().jinit_PlatformInputMappingFactory_0();
            }
        }
        return ::jstatic["PlatformInputMappingFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PlatformInputMappingFactory.jclinitstate[0] != 3) ::jclinit(::PlatformInputMappingFactory);
        ::jstatic["PlatformInputMappingFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlatformInputMappingFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PlatformInputMappingFactory.staticGet_instance();
    }
    

    function getPersistentInputMappingInstance_0() {
        try {
            if ((this.inputToGameKeyMapping == ::PersistentInputMapping.getNullInstance_0())) {
                this.inputToGameKeyMapping = ::MotionLaptopGameInputMapping().jinit_MotionLaptopGameInputMapping_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            } else {
                throw jcaught0;
            }
        }
        return this.inputToGameKeyMapping;
    }
}


