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
// package org.allbinary.layer.event

::LayerManagerEventHandler <- class(::BasicEventHandler) {
    static jclassname = "LayerManagerEventHandler";
    static jpackage = "org.allbinary.layer.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "LayerManagerEventHandler"];
    list = null;
    CREATE = null;
    DELETE = null;

    function initFields_LayerManagerEventHandler() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.CREATE = "Create";
        this.DELETE = "Delete";
    }
    function staticGet_instance() {
        if (::LayerManagerEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::LayerManagerEventHandler);
            if (!("LayerManagerEventHandler.instance" in ::jstatic)) {
                ::jstatic["LayerManagerEventHandler.instance"] <- null;
                ::jstatic["LayerManagerEventHandler.instance"] <- ::LayerManagerEventHandler().jinit_LayerManagerEventHandler_0();
            }
        }
        return ::jstatic["LayerManagerEventHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::LayerManagerEventHandler.jclinitstate[0] != 3) ::jclinit(::LayerManagerEventHandler);
        ::jstatic["LayerManagerEventHandler.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerManagerEventHandler, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LayerManagerEventHandler.staticGet_instance();
    }
    

    function jinit_LayerManagerEventHandler_0() {
        if (::LayerManagerEventHandler.jclinitstate[0] != 3) ::jclinit(::LayerManagerEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_LayerManagerEventHandler();
        return this;
    }
    

    function addListener_1(layerManagerEventListener) {
        if (!::jcall(this.list, "contains_1", layerManagerEventListener)) {
            this.list.add_1(layerManagerEventListener);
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
                local layerManagerEventListener = this.list.objectArray[index];
                layerManagerEventListener.onCreateLayerManagerEvent_1(eventObject);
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
    

    function fireDeleteEvent_1(eventObject) {
        for (local index = this.list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            try {
                local layerManagerEventListener = this.list.objectArray[index];
                layerManagerEventListener.onDeleteLayerManagerEvent_1(eventObject);
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::EventStrings.getInstance_0().FIRE_EVENT, e);
                } else {
                    throw jcaught1;
                }
            }
        }
        local eventListenerInterfaceList = this.eventListenerInterfaceList;
        local eventListenerInterface = null;
        local layerManagerEventListenerInterface = null;
        local listenerIndex = 0;
        while ((listenerIndex < eventListenerInterfaceList.size_0())) {
            try {
                eventListenerInterface = eventListenerInterfaceList.objectArray[listenerIndex];
                layerManagerEventListenerInterface = (eventListenerInterface);
                layerManagerEventListenerInterface.onDeleteLayerManagerEvent_1(eventObject);
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::EventStrings.getInstance_0().FIRE_EVENT, e);
                } else {
                    throw jcaught2;
                }
            }
            listenerIndex += (listenerIndex != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local layerManagerEventListenerInterface = (eventListenerInterface);
        layerManagerEventListenerInterface.onCreateLayerManagerEvent_1(eventObject);
    }
}


