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
// package org.allbinary.media.graphics.geography.map.event

::GeographicMapCellPositionEventHandler <- class(::BasicEventHandler) {
    static jclassname = "GeographicMapCellPositionEventHandler";
    static jpackage = "org.allbinary.media.graphics.geography.map.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeographicMapCellPositionEventHandler"];
    list = null;

    function initFields_GeographicMapCellPositionEventHandler() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::GeographicMapCellPositionEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::GeographicMapCellPositionEventHandler);
            if (!("GeographicMapCellPositionEventHandler.instance" in ::jstatic)) {
                ::jstatic["GeographicMapCellPositionEventHandler.instance"] <- null;
                ::jstatic["GeographicMapCellPositionEventHandler.instance"] <- ::GeographicMapCellPositionEventHandler().jinit_GeographicMapCellPositionEventHandler_0();
            }
        }
        return ::jstatic["GeographicMapCellPositionEventHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::GeographicMapCellPositionEventHandler.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellPositionEventHandler);
        ::jstatic["GeographicMapCellPositionEventHandler.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeographicMapCellPositionEventHandler, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GeographicMapCellPositionEventHandler.staticGet_instance();
    }
    

    function jinit_GeographicMapCellPositionEventHandler_0() {
        if (::GeographicMapCellPositionEventHandler.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellPositionEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_GeographicMapCellPositionEventHandler();
        return this;
    }
    

    function addListener_1(miniMapLayer) {
        if (!::jcall(this.list, "contains_1", miniMapLayer)) {
            this.list.add_1(miniMapLayer);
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
                local miniMapLayer = this.list.get_1(index);
                miniMapLayer.onGeographicMapCellPositionEvent_1(eventObject);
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
    

    function fireRemoveEvent_1(eventObject) {
        local list = this.eventListenerInterfaceList;
        for (local index = this.list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            try {
                local miniMapLayer = this.list.get_1(index);
                miniMapLayer.onRemoveGeographicMapCellPositionEvent_1(eventObject);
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
        local eventListenerInterface = null;
        local geographicMapCellPositionEventListenerInterface = null;
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            try {
                eventListenerInterface = list.get_1(index);
                geographicMapCellPositionEventListenerInterface = (eventListenerInterface);
                geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent_1(eventObject);
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::EventStrings.getInstance_0().FIRE_EVENT, e);
                } else {
                    throw jcaught2;
                }
            }
        }
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local geographicMapCellPositionEventListenerInterface = (eventListenerInterface);
        geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent_1(eventObject);
    }
}


