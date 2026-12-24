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
// package org.allbinary.graphics.j2me.workarea.canvas.event

::MyCanvasEventService <- class(::JObject) {
    static jclassname = "MyCanvasEventService";
    static jpackage = "org.allbinary.graphics.j2me.workarea.canvas.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "MyCanvasEventService"];

    function initFields_MyCanvasEventService() {
    }
    function staticGet_listenerList() {
        if (::MyCanvasEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyCanvasEventService);
            if (!("MyCanvasEventService.listenerList" in ::jstatic)) {
                ::jstatic["MyCanvasEventService.listenerList"] <- null;
                ::jstatic["MyCanvasEventService.listenerList"] <- ::EventListenerList().jinit_EventListenerList_0();
            }
        }
        return ::jstatic["MyCanvasEventService.listenerList"];
    }
    function staticSet_listenerList(value) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::jstatic["MyCanvasEventService.listenerList"] <- value;
        return value;
    };
    function staticGet_DELETE() {
        if (::MyCanvasEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyCanvasEventService);
            if (!("MyCanvasEventService.DELETE" in ::jstatic)) {
                ::jstatic["MyCanvasEventService.DELETE"] <- null;
                ::jstatic["MyCanvasEventService.DELETE"] <- "delete";
            }
        }
        return ::jstatic["MyCanvasEventService.DELETE"];
    }
    function staticSet_DELETE(value) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::jstatic["MyCanvasEventService.DELETE"] <- value;
        return value;
    };
    function staticGet_DUPLICATE() {
        if (::MyCanvasEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyCanvasEventService);
            if (!("MyCanvasEventService.DUPLICATE" in ::jstatic)) {
                ::jstatic["MyCanvasEventService.DUPLICATE"] <- null;
                ::jstatic["MyCanvasEventService.DUPLICATE"] <- "duplicate";
            }
        }
        return ::jstatic["MyCanvasEventService.DUPLICATE"];
    }
    function staticSet_DUPLICATE(value) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::jstatic["MyCanvasEventService.DUPLICATE"] <- value;
        return value;
    };
    function staticGet_SELECT() {
        if (::MyCanvasEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyCanvasEventService);
            if (!("MyCanvasEventService.SELECT" in ::jstatic)) {
                ::jstatic["MyCanvasEventService.SELECT"] <- null;
                ::jstatic["MyCanvasEventService.SELECT"] <- "select";
            }
        }
        return ::jstatic["MyCanvasEventService.SELECT"];
    }
    function staticSet_SELECT(value) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::jstatic["MyCanvasEventService.SELECT"] <- value;
        return value;
    };
    function staticGet_ROTATE() {
        if (::MyCanvasEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyCanvasEventService);
            if (!("MyCanvasEventService.ROTATE" in ::jstatic)) {
                ::jstatic["MyCanvasEventService.ROTATE"] <- null;
                ::jstatic["MyCanvasEventService.ROTATE"] <- "rotate";
            }
        }
        return ::jstatic["MyCanvasEventService.ROTATE"];
    }
    function staticSet_ROTATE(value) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::jstatic["MyCanvasEventService.ROTATE"] <- value;
        return value;
    };
    function staticGet_EXPLODE() {
        if (::MyCanvasEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyCanvasEventService);
            if (!("MyCanvasEventService.EXPLODE" in ::jstatic)) {
                ::jstatic["MyCanvasEventService.EXPLODE"] <- null;
                ::jstatic["MyCanvasEventService.EXPLODE"] <- "explode";
            }
        }
        return ::jstatic["MyCanvasEventService.EXPLODE"];
    }
    function staticSet_EXPLODE(value) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::jstatic["MyCanvasEventService.EXPLODE"] <- value;
        return value;
    };
    function staticGet_AUTOEXPLODE() {
        if (::MyCanvasEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyCanvasEventService);
            if (!("MyCanvasEventService.AUTOEXPLODE" in ::jstatic)) {
                ::jstatic["MyCanvasEventService.AUTOEXPLODE"] <- null;
                ::jstatic["MyCanvasEventService.AUTOEXPLODE"] <- "autoExplode";
            }
        }
        return ::jstatic["MyCanvasEventService.AUTOEXPLODE"];
    }
    function staticSet_AUTOEXPLODE(value) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::jstatic["MyCanvasEventService.AUTOEXPLODE"] <- value;
        return value;
    };
    function staticGet_CENTER() {
        if (::MyCanvasEventService.jclinitstate[0] != 3) {
            ::jclinit(::MyCanvasEventService);
            if (!("MyCanvasEventService.CENTER" in ::jstatic)) {
                ::jstatic["MyCanvasEventService.CENTER"] <- null;
                ::jstatic["MyCanvasEventService.CENTER"] <- "center";
            }
        }
        return ::jstatic["MyCanvasEventService.CENTER"];
    }
    function staticSet_CENTER(value) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::jstatic["MyCanvasEventService.CENTER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MyCanvasEventService, ["listenerList", "DELETE", "DUPLICATE", "SELECT", "ROTATE", "EXPLODE", "AUTOEXPLODE", "CENTER"]);
    }
    

    function jinit_MyCanvasEventService_0() {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MyCanvasEventService();
        return this;
    }
    

    function addListener_1(listener) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::MyCanvasEventService.staticGet_listenerList().add_2(::jgetclass(listener), listener);
    }
    

    function removeListener_1(listener) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        ::MyCanvasEventService.staticGet_listenerList().remove_2(::jgetclass(listener), listener);
    }
    

    function fire_1(evt) {
        if (::MyCanvasEventService.jclinitstate[0] != 3) ::jclinit(::MyCanvasEventService);
        local listeners = ::MyCanvasEventService.staticGet_listenerList().getListenerList_0();
        for (local i = 0; (i < listeners.len()); i += (i <= 2147483645 ? 2 : 2 - 4294967296)) {
            if ((listeners[i] == ::jgetclass(listeners[::jint(i + 1)]))) {
                if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyCanvasEventService.staticGet_DELETE()) == 0)) {
                    (listeners[::jint(i + 1)]).delete_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyCanvasEventService.staticGet_DUPLICATE()) == 0)) {
                    (listeners[::jint(i + 1)]).duplicate_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyCanvasEventService.staticGet_SELECT()) == 0)) {
                    (listeners[::jint(i + 1)]).select_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyCanvasEventService.staticGet_ROTATE()) == 0)) {
                    (listeners[::jint(i + 1)]).rotate_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyCanvasEventService.staticGet_EXPLODE()) == 0)) {
                    (listeners[::jint(i + 1)]).explode_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyCanvasEventService.staticGet_AUTOEXPLODE()) == 0)) {
                    (listeners[::jint(i + 1)]).autoExplode_1(evt);
                } else if ((::jcall(evt.getCommand_0(), "compareTo_1", ::MyCanvasEventService.staticGet_CENTER()) == 0)) {
                    (listeners[::jint(i + 1)]).center_1(evt);
                }
            }
        }
    }
}


