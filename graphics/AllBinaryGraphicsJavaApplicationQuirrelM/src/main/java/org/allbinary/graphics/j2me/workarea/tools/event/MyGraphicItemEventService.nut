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
// package org.allbinary.graphics.j2me.workarea.tools.event

::MyGraphicItemEventService <- class(::JObject) {
    static jclassname = "MyGraphicItemEventService";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "MyGraphicItemEventService"];

    function initFields_MyGraphicItemEventService() {
    }
    function staticGet_listenerList() {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyGraphicItemEventService);
            if (!("MyGraphicItemEventService.listenerList" in ::jstatic)) {
                ::jstatic["MyGraphicItemEventService.listenerList"] <- null;
                ::jstatic["MyGraphicItemEventService.listenerList"] <- ::EventListenerList().jinit_EventListenerList_0();
            }
        }
        return ::jstatic["MyGraphicItemEventService.listenerList"];
    }
    function staticSet_listenerList(value) {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        ::jstatic["MyGraphicItemEventService.listenerList"] <- value;
        return value;
    };
    function staticGet_DELETE() {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyGraphicItemEventService);
            if (!("MyGraphicItemEventService.DELETE" in ::jstatic)) {
                ::jstatic["MyGraphicItemEventService.DELETE"] <- null;
                ::jstatic["MyGraphicItemEventService.DELETE"] <- "delete";
            }
        }
        return ::jstatic["MyGraphicItemEventService.DELETE"];
    }
    function staticSet_DELETE(value) {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        ::jstatic["MyGraphicItemEventService.DELETE"] <- value;
        return value;
    };
    function staticGet_DESELECT() {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyGraphicItemEventService);
            if (!("MyGraphicItemEventService.DESELECT" in ::jstatic)) {
                ::jstatic["MyGraphicItemEventService.DESELECT"] <- null;
                ::jstatic["MyGraphicItemEventService.DESELECT"] <- "deselect";
            }
        }
        return ::jstatic["MyGraphicItemEventService.DESELECT"];
    }
    function staticSet_DESELECT(value) {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        ::jstatic["MyGraphicItemEventService.DESELECT"] <- value;
        return value;
    };
    function staticGet_SELECT() {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyGraphicItemEventService);
            if (!("MyGraphicItemEventService.SELECT" in ::jstatic)) {
                ::jstatic["MyGraphicItemEventService.SELECT"] <- null;
                ::jstatic["MyGraphicItemEventService.SELECT"] <- "select";
            }
        }
        return ::jstatic["MyGraphicItemEventService.SELECT"];
    }
    function staticSet_SELECT(value) {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        ::jstatic["MyGraphicItemEventService.SELECT"] <- value;
        return value;
    };
    function staticGet_DUPLICATE() {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyGraphicItemEventService);
            if (!("MyGraphicItemEventService.DUPLICATE" in ::jstatic)) {
                ::jstatic["MyGraphicItemEventService.DUPLICATE"] <- null;
                ::jstatic["MyGraphicItemEventService.DUPLICATE"] <- "duplicate";
            }
        }
        return ::jstatic["MyGraphicItemEventService.DUPLICATE"];
    }
    function staticSet_DUPLICATE(value) {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        ::jstatic["MyGraphicItemEventService.DUPLICATE"] <- value;
        return value;
    };
    function staticGet_ROTATE() {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyGraphicItemEventService);
            if (!("MyGraphicItemEventService.ROTATE" in ::jstatic)) {
                ::jstatic["MyGraphicItemEventService.ROTATE"] <- null;
                ::jstatic["MyGraphicItemEventService.ROTATE"] <- "rotate";
            }
        }
        return ::jstatic["MyGraphicItemEventService.ROTATE"];
    }
    function staticSet_ROTATE(value) {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        ::jstatic["MyGraphicItemEventService.ROTATE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MyGraphicItemEventService, ["listenerList", "DELETE", "DESELECT", "SELECT", "DUPLICATE", "ROTATE"]);
    }
    

    function jinit_MyGraphicItemEventService_0() {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MyGraphicItemEventService();
        return this;
    }
    

    function addListener_1(listener) {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        ::MyGraphicItemEventService.staticGet_listenerList().add_2(::jgetclass(listener), listener);
    }
    

    function removeListener_1(listener) {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        ::MyGraphicItemEventService.staticGet_listenerList().remove_2(::jgetclass(listener), listener);
    }
    

    function fire_1(evt) {
        if (::MyGraphicItemEventService.jclinitstate[0] != 3) ::jclinit(::MyGraphicItemEventService);
        local listeners = ::MyGraphicItemEventService.staticGet_listenerList().getListenerList_0();
        for (local i = 0; (i < listeners.len()); i += (i <= 2147483645 ? 2 : 2 - 4294967296)) {
            if ((listeners[i] == ::jgetclass(listeners[::jint(i + 1)]))) {
                if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyGraphicItemEventService.staticGet_SELECT()) == 0)) {
                    (listeners[::jint(i + 1)]).highlight_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyGraphicItemEventService.staticGet_DESELECT()) == 0)) {
                    (listeners[::jint(i + 1)]).deselect_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyGraphicItemEventService.staticGet_DELETE()) == 0)) {
                    (listeners[::jint(i + 1)]).delete_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyGraphicItemEventService.staticGet_DUPLICATE()) == 0)) {
                    (listeners[::jint(i + 1)]).duplicate_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyGraphicItemEventService.staticGet_ROTATE()) == 0)) {
                    (listeners[::jint(i + 1)]).rotate_1(evt);
                }
            }
        }
    }
}


