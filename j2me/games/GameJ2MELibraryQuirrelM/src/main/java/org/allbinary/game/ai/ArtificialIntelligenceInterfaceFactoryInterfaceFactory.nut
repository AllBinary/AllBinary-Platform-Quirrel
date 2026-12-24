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
// package org.allbinary.game.ai

::ArtificialIntelligenceInterfaceFactoryInterfaceFactory <- class(::JObject) {
    static jclassname = "ArtificialIntelligenceInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.game.ai";
    static jinterfaces = " ";
    static jclinitstate = [0, "ArtificialIntelligenceInterfaceFactoryInterfaceFactory"];
    list = null;

    function initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory() {
        this.list = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
    }

    function jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0() {
        if (::ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::ArtificialIntelligenceInterfaceFactoryInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::ArtificialIntelligenceInterfaceFactoryInterfaceFactory);
            if (!("ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON"] <- null;
                ::jstatic["ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON"] <- ::ArtificialIntelligenceInterfaceFactoryInterfaceFactory().jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0();
            }
        }
        return ::jstatic["ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::ArtificialIntelligenceInterfaceFactoryInterfaceFactory);
        ::jstatic["ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ArtificialIntelligenceInterfaceFactoryInterfaceFactory, ["SINGLETON"]);
    }
    

    function clear_0() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function getInstance_0() {
        return ::ArtificialIntelligenceInterfaceFactoryInterfaceFactory.staticGet_SINGLETON();
    }
    

    function getInstanceFromCollection_1(hashtable) {
        local typeInteger = hashtable.get_1(::BasicAI.staticGet_ID());
        local type_ = ::jcall(typeInteger, "intValue_0");
        local artificialIntelligenceInterfaceFactoryInterface = this.list.objectArray[::jint(type_ - 1)];
        return artificialIntelligenceInterfaceFactoryInterface;
    }
    

    function add_1(artificialIntelligenceInterfaceFactoryInterface) {
        this.list.add_1(artificialIntelligenceInterfaceFactoryInterface);
    }
}


