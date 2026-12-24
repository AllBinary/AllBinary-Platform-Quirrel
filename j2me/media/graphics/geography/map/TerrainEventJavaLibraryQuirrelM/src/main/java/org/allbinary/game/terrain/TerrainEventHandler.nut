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
// package org.allbinary.game.terrain

::TerrainEventHandler <- class(::BasicEventHandler) {
    static jclassname = "TerrainEventHandler";
    static jpackage = "org.allbinary.game.terrain";
    static jinterfaces = " ";
    static jclinitstate = [0, "TerrainEventHandler"];
    list = null;

    function initFields_TerrainEventHandler() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_hashtable() {
        if (::TerrainEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::TerrainEventHandler);
            if (!("TerrainEventHandler.hashtable" in ::jstatic)) {
                ::jstatic["TerrainEventHandler.hashtable"] <- null;
                ::jstatic["TerrainEventHandler.hashtable"] <- ::StdUtil.getInstance_0().NULL_TABLE;
            }
        }
        return ::jstatic["TerrainEventHandler.hashtable"];
    }
    function staticSet_hashtable(value) {
        if (::TerrainEventHandler.jclinitstate[0] != 3) ::jclinit(::TerrainEventHandler);
        ::jstatic["TerrainEventHandler.hashtable"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TerrainEventHandler, ["hashtable"]);
    }
    

    function init_0() {
        if (::TerrainEventHandler.jclinitstate[0] != 3) ::jclinit(::TerrainEventHandler);
        ::TerrainEventHandler.staticSet_hashtable(::StdUtil.getInstance_0().createHashtable_0());
    }
    

    function getInstance_1(anyType) {
        if (::TerrainEventHandler.jclinitstate[0] != 3) ::jclinit(::TerrainEventHandler);
        local eventHandlerCanBeNull = ::TerrainEventHandler.staticGet_hashtable().get_1(anyType);
        if ((eventHandlerCanBeNull == null)) {
            eventHandlerCanBeNull = ::TerrainEventHandler().jinit_TerrainEventHandler_0();
            ::TerrainEventHandler.staticGet_hashtable().put_2(anyType, eventHandlerCanBeNull);
        }
        return eventHandlerCanBeNull;
    }
    

    function jinit_TerrainEventHandler_0() {
        if (::TerrainEventHandler.jclinitstate[0] != 3) ::jclinit(::TerrainEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_TerrainEventHandler();
        return this;
    }
    

    function addListener_1(terrainEventListener) {
        if (!::jcall(this.list, "contains_1", terrainEventListener)) {
            this.list.add_1(terrainEventListener);
        }
    }
    

    function removeAllListeners_0() {
        this.list.clear_0();
        ::BasicEventHandler.removeAllListeners_0.call(this);
    }
    

    function removeListener_1(eventListenerInterface) {
        this.list.remove_1(eventListenerInterface);
        ::BasicEventHandler.removeListener_1.call(this, eventListenerInterface);
    }
    

    function fireEvent_1(eventObject) {
        for (local index = this.list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            try {
                local terrainEventListener = this.list.get_1(index);
                terrainEventListener.onTerrainEvent_1(eventObject);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::EventStrings.getInstance_0().FIRE_EVENT, e);
                } else {
                    throw jcaught0;
                }
            }
        }
        ::BasicEventHandler.fireEvent_1.call(this, eventObject);
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local terrainEventListenerInterface = eventListenerInterface;
        terrainEventListenerInterface.onTerrainEvent_1(eventObject);
    }
}


