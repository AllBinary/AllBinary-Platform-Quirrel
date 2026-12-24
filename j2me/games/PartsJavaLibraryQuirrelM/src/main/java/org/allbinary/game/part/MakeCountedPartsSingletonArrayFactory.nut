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
// package org.allbinary.game.part

::MakeCountedPartsSingletonArrayFactory <- class(::JObject) {
    static jclassname = "MakeCountedPartsSingletonArrayFactory";
    static jpackage = "org.allbinary.game.part";
    static jinterfaces = " ";
    static jclinitstate = [0, "MakeCountedPartsSingletonArrayFactory"];
    logUtil = null;
    list = null;

    function initFields_MakeCountedPartsSingletonArrayFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.list = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
    }

    function jinit_MakeCountedPartsSingletonArrayFactory_0() {
        if (::MakeCountedPartsSingletonArrayFactory.jclinitstate[0] != 3) ::jclinit(::MakeCountedPartsSingletonArrayFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MakeCountedPartsSingletonArrayFactory();
        return this;
    }
    function staticGet_instance() {
        if (::MakeCountedPartsSingletonArrayFactory.jclinitstate[0] != 3) {
            ::jclinit(::MakeCountedPartsSingletonArrayFactory);
            if (!("MakeCountedPartsSingletonArrayFactory.instance" in ::jstatic)) {
                ::jstatic["MakeCountedPartsSingletonArrayFactory.instance"] <- null;
                ::jstatic["MakeCountedPartsSingletonArrayFactory.instance"] <- ::MakeCountedPartsSingletonArrayFactory().jinit_MakeCountedPartsSingletonArrayFactory_0();
            }
        }
        return ::jstatic["MakeCountedPartsSingletonArrayFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::MakeCountedPartsSingletonArrayFactory.jclinitstate[0] != 3) ::jclinit(::MakeCountedPartsSingletonArrayFactory);
        ::jstatic["MakeCountedPartsSingletonArrayFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MakeCountedPartsSingletonArrayFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MakeCountedPartsSingletonArrayFactory.staticGet_instance();
    }
    

    function getUpdated_1(partInterfaceArray) {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        for (local index = 0; (index < partInterfaceArray.len()); index++) {
            this.list.add_1(partInterfaceArray[index]);
        }
        local countedBasicArrayList = ::CountedPickedUpLayerInterfaceFactoryPool.getInstance_0().getList_0();
        local layerInterfaceFactoryInterface = null;
        local size = countedBasicArrayList.size_0();
        for (local index = 0; (index < size); index++) {
            layerInterfaceFactoryInterface = countedBasicArrayList.objectArray[index];
            this.list.add_1(::CountedLayerInterfaceFactoryPart().jinit_CountedLayerInterfaceFactoryPart_2(0, layerInterfaceFactoryInterface));
        }
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Total Parts: ");
        stringBuffer.appendint_1(this.list.size_0());
        stringBuffer.append_1(" Counted: ");
        stringBuffer.appendint_1(countedBasicArrayList.size_0());
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, commonStrings.GET_INSTANCE);
        local newPartInterfaceArray = ::jnewarray(this.list.size_0(), null);
        local newSize = newPartInterfaceArray.len();
        for (local index = 0; (index < newSize); index++) {
            newPartInterfaceArray[index] = this.list.get_1(index);
        }
        return newPartInterfaceArray;
    }
}


