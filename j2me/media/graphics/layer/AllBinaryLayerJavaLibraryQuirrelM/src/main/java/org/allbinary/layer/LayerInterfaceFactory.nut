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
// package org.allbinary.layer

::LayerInterfaceFactory <- class(::JObject) {
    static jclassname = "LayerInterfaceFactory";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "LayerInterfaceFactory"];
    logUtil = null;
    list = null;
    HASHTABLE_LABEL = null;

    function initFields_LayerInterfaceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.list = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        this.HASHTABLE_LABEL = "Hashtable: ";
    }

    function jinit_LayerInterfaceFactory_0() {
        if (::LayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::LayerInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerInterfaceFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::LayerInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::LayerInterfaceFactory);
            if (!("LayerInterfaceFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["LayerInterfaceFactory.SINGLETON"] <- null;
                ::jstatic["LayerInterfaceFactory.SINGLETON"] <- ::LayerInterfaceFactory().jinit_LayerInterfaceFactory_0();
            }
        }
        return ::jstatic["LayerInterfaceFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::LayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::LayerInterfaceFactory);
        ::jstatic["LayerInterfaceFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerInterfaceFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::LayerInterfaceFactory.staticGet_SINGLETON();
    }
    

    function init_0() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function getNexInstance_4(hashtable, x, y, z) {
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.HASHTABLE_LABEL).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", hashtable)), "toString_0"), this, commonStrings.GET_INSTANCE);
        local typeInteger = hashtable.get_1(::Layer.staticGet_ID());
        local layerInterfaceFactoryInterface = this.list.objectArray[::jint(::jcall(typeInteger, "intValue_0") - 1)];
        return layerInterfaceFactoryInterface.getNextInstance_4(hashtable, x, y, z);
    }
    

    function add_1(layerInterfaceFactoryInterface) {
        this.list.add_1(layerInterfaceFactoryInterface);
    }
}


