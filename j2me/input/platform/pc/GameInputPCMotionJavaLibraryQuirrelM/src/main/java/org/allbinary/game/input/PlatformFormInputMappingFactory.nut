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

::PlatformFormInputMappingFactory <- class(::JObject) {
    static jclassname = "PlatformFormInputMappingFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlatformFormInputMappingFactory"];
    logUtil = null;
    inputToGameKeyMapping = null;

    function initFields_PlatformFormInputMappingFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.inputToGameKeyMapping = ::InputToGameKeyMapping.getNullInstance_0();
    }

    function jinit_PlatformFormInputMappingFactory_0() {
        if (::PlatformFormInputMappingFactory.jclinitstate[0] != 3) ::jclinit(::PlatformFormInputMappingFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformFormInputMappingFactory();
        return this;
    }
    function staticGet_instance() {
        if (::PlatformFormInputMappingFactory.jclinitstate[0] != 3) {
            ::jclinit(::PlatformFormInputMappingFactory);
            if (!("PlatformFormInputMappingFactory.instance" in ::jstatic)) {
                ::jstatic["PlatformFormInputMappingFactory.instance"] <- null;
                ::jstatic["PlatformFormInputMappingFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["PlatformFormInputMappingFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PlatformFormInputMappingFactory.jclinitstate[0] != 3) ::jclinit(::PlatformFormInputMappingFactory);
        ::jstatic["PlatformFormInputMappingFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlatformFormInputMappingFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::PlatformFormInputMappingFactory.jclinitstate[0] != 3) ::jclinit(::PlatformFormInputMappingFactory);
        if ((::PlatformFormInputMappingFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::PlatformFormInputMappingFactory.staticSet_instance(::PlatformFormInputMappingFactory().jinit_PlatformFormInputMappingFactory_0());
        }
        return ::PlatformFormInputMappingFactory.staticGet_instance();
    }
    

    function getOrCreate_0() {
        try {
            if ((this.inputToGameKeyMapping == ::InputToGameKeyMapping.getNullInstance_0())) {
                local pcKeyFactory = ::PCKeyFactory.getInstance_0();
                local inputToGameKeyMapping = ::InputToGameKeyMapping().jinit_InputToGameKeyMapping_0();
                local gameKeyFactory = ::GameKeyFactory.getInstance_0();
                local basicTouchInputFactory = ::BasicTouchInputFactory.getInstance_0();
                inputToGameKeyMapping.add_2(gameKeyFactory.UP, pcKeyFactory.DPAD_UP);
                inputToGameKeyMapping.add_2(gameKeyFactory.DOWN, pcKeyFactory.DPAD_DOWN);
                inputToGameKeyMapping.add_2(gameKeyFactory.LEFT, pcKeyFactory.DPAD_LEFT);
                inputToGameKeyMapping.add_2(gameKeyFactory.RIGHT, pcKeyFactory.DPAD_RIGHT);
                inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM1, pcKeyFactory.ENTER);
                inputToGameKeyMapping.add_2(gameKeyFactory.UP, basicTouchInputFactory.UP);
                inputToGameKeyMapping.add_2(gameKeyFactory.LEFT, basicTouchInputFactory.LEFT);
                inputToGameKeyMapping.add_2(gameKeyFactory.RIGHT, basicTouchInputFactory.RIGHT);
                inputToGameKeyMapping.add_2(gameKeyFactory.DOWN, basicTouchInputFactory.DOWN);
                this.inputToGameKeyMapping = inputToGameKeyMapping;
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


