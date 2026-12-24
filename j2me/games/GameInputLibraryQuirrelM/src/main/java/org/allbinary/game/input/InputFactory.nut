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

::InputFactory <- class(::JObject) {
    static jclassname = "InputFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputFactory"];
    logUtil = null;
    commonStrings = null;
    KEY_CODE_LABEL = null;
    DEVICE_ID_LABEL = null;
    MAX = 0;
    inputIntegerArray = null;
    NO_INPUT = null;

    function initFields_InputFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.KEY_CODE_LABEL = "KeyCode: ";
        this.DEVICE_ID_LABEL = "DeviceId: ";
        this.MAX = ::SmallIntegerSingletonFactory.getInstance_0().getMin_0();
        this.inputIntegerArray = ::jnewarray(this.MAX, null);
        this.NO_INPUT = ::Input().jinit_Input_2(0, this.commonStrings.UNKNOWN);
    }
    function staticGet_instance() {
        if (::InputFactory.jclinitstate[0] != 3) {
            ::jclinit(::InputFactory);
            if (!("InputFactory.instance" in ::jstatic)) {
                ::jstatic["InputFactory.instance"] <- null;
                ::jstatic["InputFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["InputFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::InputFactory.jclinitstate[0] != 3) ::jclinit(::InputFactory);
        ::jstatic["InputFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::InputFactory.jclinitstate[0] != 3) ::jclinit(::InputFactory);
        if ((::InputFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::InputFactory.staticSet_instance(::InputFactory().jinit_InputFactory_0());
        }
        return ::InputFactory.staticGet_instance();
    }
    

    function jinit_InputFactory_0() {
        if (::InputFactory.jclinitstate[0] != 3) ::jclinit(::InputFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputFactory();
        local size = this.inputIntegerArray.len();
        for (local index = 0; (index < size); index++) {
            this.inputIntegerArray[index] = this.NO_INPUT;
        }
        return this;
    }
    

    function add_2(id, input) {
        this.inputIntegerArray[id] = input;
    }
    

    function getInstanceById_1(id) {
        if ((id < 0)) {
            id = ::jint(-id);
        }
        if ((id > this.inputIntegerArray.len())) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Warning id: ").appendint_1(id), "toString_0"), this, this.commonStrings.GET_INSTANCE);
            return this.NO_INPUT;
        }
        return this.inputIntegerArray[id];
    }
}


