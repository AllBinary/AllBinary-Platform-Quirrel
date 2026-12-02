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
// package org.allbinary.log

::LOGGING <- class(::JObject) {
    static jclassname = "LOGGING";
    static jpackage = "org.allbinary.log";
    static jinterfaces = " ";
    name = null;

    function initFields_LOGGING() {
        ;
    }
    function staticGet_logging() {
        if (!("LOGGING.logging" in ::jstatic)) {
            ::jstatic["LOGGING.logging"] <- null;
            ::jstatic["LOGGING.logging"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
        }
        return ::jstatic["LOGGING.logging"];
    }
    function staticSet_logging(value) {
        ::jstatic["LOGGING.logging"] <- value;
        return value;
    };
    function staticGet_GRAPHICSPAINT() {
        if (!("LOGGING.GRAPHICSPAINT" in ::jstatic)) {
            ::jstatic["LOGGING.GRAPHICSPAINT"] <- null;
            ::jstatic["LOGGING.GRAPHICSPAINT"] <- ::LOGGING().jinit_LOGGING_1("Graphics Paint");
        }
        return ::jstatic["LOGGING.GRAPHICSPAINT"];
    }
    function staticSet_GRAPHICSPAINT(value) {
        ::jstatic["LOGGING.GRAPHICSPAINT"] <- value;
        return value;
    };
    function staticGet_GRAPHICSCREATION() {
        if (!("LOGGING.GRAPHICSCREATION" in ::jstatic)) {
            ::jstatic["LOGGING.GRAPHICSCREATION"] <- null;
            ::jstatic["LOGGING.GRAPHICSCREATION"] <- ::LOGGING().jinit_LOGGING_1("Graphics Creation");
        }
        return ::jstatic["LOGGING.GRAPHICSCREATION"];
    }
    function staticSet_GRAPHICSCREATION(value) {
        ::jstatic["LOGGING.GRAPHICSCREATION"] <- value;
        return value;
    };
    function staticGet_GRAPHICSDELETION() {
        if (!("LOGGING.GRAPHICSDELETION" in ::jstatic)) {
            ::jstatic["LOGGING.GRAPHICSDELETION"] <- null;
            ::jstatic["LOGGING.GRAPHICSDELETION"] <- ::LOGGING().jinit_LOGGING_1("Graphics Deletion");
        }
        return ::jstatic["LOGGING.GRAPHICSDELETION"];
    }
    function staticSet_GRAPHICSDELETION(value) {
        ::jstatic["LOGGING.GRAPHICSDELETION"] <- value;
        return value;
    };
    function staticGet_LOADINGERROR() {
        if (!("LOGGING.LOADINGERROR" in ::jstatic)) {
            ::jstatic["LOGGING.LOADINGERROR"] <- null;
            ::jstatic["LOGGING.LOADINGERROR"] <- ::LOGGING().jinit_LOGGING_1("Loading Error");
        }
        return ::jstatic["LOGGING.LOADINGERROR"];
    }
    function staticSet_LOADINGERROR(value) {
        ::jstatic["LOGGING.LOADINGERROR"] <- value;
        return value;
    };
    function staticGet_MENUEVENT() {
        if (!("LOGGING.MENUEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.MENUEVENT"] <- null;
            ::jstatic["LOGGING.MENUEVENT"] <- ::LOGGING().jinit_LOGGING_1("Menu Action Event");
        }
        return ::jstatic["LOGGING.MENUEVENT"];
    }
    function staticSet_MENUEVENT(value) {
        ::jstatic["LOGGING.MENUEVENT"] <- value;
        return value;
    };
    function staticGet_MOUSEEVENT() {
        if (!("LOGGING.MOUSEEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.MOUSEEVENT"] <- null;
            ::jstatic["LOGGING.MOUSEEVENT"] <- ::LOGGING().jinit_LOGGING_1("Mouse Action Event");
        }
        return ::jstatic["LOGGING.MOUSEEVENT"];
    }
    function staticSet_MOUSEEVENT(value) {
        ::jstatic["LOGGING.MOUSEEVENT"] <- value;
        return value;
    };
    function staticGet_KEYEVENT() {
        if (!("LOGGING.KEYEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.KEYEVENT"] <- null;
            ::jstatic["LOGGING.KEYEVENT"] <- ::LOGGING().jinit_LOGGING_1("Keyboard Action Event");
        }
        return ::jstatic["LOGGING.KEYEVENT"];
    }
    function staticSet_KEYEVENT(value) {
        ::jstatic["LOGGING.KEYEVENT"] <- value;
        return value;
    };
    function staticGet_ACTIONEVENT() {
        if (!("LOGGING.ACTIONEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.ACTIONEVENT"] <- null;
            ::jstatic["LOGGING.ACTIONEVENT"] <- ::LOGGING().jinit_LOGGING_1("Action Event");
        }
        return ::jstatic["LOGGING.ACTIONEVENT"];
    }
    function staticSet_ACTIONEVENT(value) {
        ::jstatic["LOGGING.ACTIONEVENT"] <- value;
        return value;
    };
    function staticGet_ADJUSTMENTEVENT() {
        if (!("LOGGING.ADJUSTMENTEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.ADJUSTMENTEVENT"] <- null;
            ::jstatic["LOGGING.ADJUSTMENTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Adjustment Action Event");
        }
        return ::jstatic["LOGGING.ADJUSTMENTEVENT"];
    }
    function staticSet_ADJUSTMENTEVENT(value) {
        ::jstatic["LOGGING.ADJUSTMENTEVENT"] <- value;
        return value;
    };
    function staticGet_COMPONENTEVENT() {
        if (!("LOGGING.COMPONENTEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.COMPONENTEVENT"] <- null;
            ::jstatic["LOGGING.COMPONENTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Component Action Event");
        }
        return ::jstatic["LOGGING.COMPONENTEVENT"];
    }
    function staticSet_COMPONENTEVENT(value) {
        ::jstatic["LOGGING.COMPONENTEVENT"] <- value;
        return value;
    };
    function staticGet_CONTAINEREVENT() {
        if (!("LOGGING.CONTAINEREVENT" in ::jstatic)) {
            ::jstatic["LOGGING.CONTAINEREVENT"] <- null;
            ::jstatic["LOGGING.CONTAINEREVENT"] <- ::LOGGING().jinit_LOGGING_1("Container Action Event");
        }
        return ::jstatic["LOGGING.CONTAINEREVENT"];
    }
    function staticSet_CONTAINEREVENT(value) {
        ::jstatic["LOGGING.CONTAINEREVENT"] <- value;
        return value;
    };
    function staticGet_FOCUSEVENT() {
        if (!("LOGGING.FOCUSEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.FOCUSEVENT"] <- null;
            ::jstatic["LOGGING.FOCUSEVENT"] <- ::LOGGING().jinit_LOGGING_1("Focus Action Event");
        }
        return ::jstatic["LOGGING.FOCUSEVENT"];
    }
    function staticSet_FOCUSEVENT(value) {
        ::jstatic["LOGGING.FOCUSEVENT"] <- value;
        return value;
    };
    function staticGet_HIERARCHYEVENT() {
        if (!("LOGGING.HIERARCHYEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.HIERARCHYEVENT"] <- null;
            ::jstatic["LOGGING.HIERARCHYEVENT"] <- ::LOGGING().jinit_LOGGING_1("Hierarchy Action Event");
        }
        return ::jstatic["LOGGING.HIERARCHYEVENT"];
    }
    function staticSet_HIERARCHYEVENT(value) {
        ::jstatic["LOGGING.HIERARCHYEVENT"] <- value;
        return value;
    };
    function staticGet_INPUTEVENT() {
        if (!("LOGGING.INPUTEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.INPUTEVENT"] <- null;
            ::jstatic["LOGGING.INPUTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Input Action Event");
        }
        return ::jstatic["LOGGING.INPUTEVENT"];
    }
    function staticSet_INPUTEVENT(value) {
        ::jstatic["LOGGING.INPUTEVENT"] <- value;
        return value;
    };
    function staticGet_INVOCATIONEVENT() {
        if (!("LOGGING.INVOCATIONEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.INVOCATIONEVENT"] <- null;
            ::jstatic["LOGGING.INVOCATIONEVENT"] <- ::LOGGING().jinit_LOGGING_1("Invocation Action Event");
        }
        return ::jstatic["LOGGING.INVOCATIONEVENT"];
    }
    function staticSet_INVOCATIONEVENT(value) {
        ::jstatic["LOGGING.INVOCATIONEVENT"] <- value;
        return value;
    };
    function staticGet_ITEMEVENT() {
        if (!("LOGGING.ITEMEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.ITEMEVENT"] <- null;
            ::jstatic["LOGGING.ITEMEVENT"] <- ::LOGGING().jinit_LOGGING_1("Item Action Event");
        }
        return ::jstatic["LOGGING.ITEMEVENT"];
    }
    function staticSet_ITEMEVENT(value) {
        ::jstatic["LOGGING.ITEMEVENT"] <- value;
        return value;
    };
    function staticGet_PAINTEVENT() {
        if (!("LOGGING.PAINTEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.PAINTEVENT"] <- null;
            ::jstatic["LOGGING.PAINTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Paint Action Event");
        }
        return ::jstatic["LOGGING.PAINTEVENT"];
    }
    function staticSet_PAINTEVENT(value) {
        ::jstatic["LOGGING.PAINTEVENT"] <- value;
        return value;
    };
    function staticGet_TEXTEVENT() {
        if (!("LOGGING.TEXTEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.TEXTEVENT"] <- null;
            ::jstatic["LOGGING.TEXTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Text Action Event");
        }
        return ::jstatic["LOGGING.TEXTEVENT"];
    }
    function staticSet_TEXTEVENT(value) {
        ::jstatic["LOGGING.TEXTEVENT"] <- value;
        return value;
    };
    function staticGet_WINDOWEVENT() {
        if (!("LOGGING.WINDOWEVENT" in ::jstatic)) {
            ::jstatic["LOGGING.WINDOWEVENT"] <- null;
            ::jstatic["LOGGING.WINDOWEVENT"] <- ::LOGGING().jinit_LOGGING_1("Window Action Event");
        }
        return ::jstatic["LOGGING.WINDOWEVENT"];
    }
    function staticSet_WINDOWEVENT(value) {
        ::jstatic["LOGGING.WINDOWEVENT"] <- value;
        return value;
    };
    

    function jinit_LOGGING_1(value) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LOGGING();
        this.name = value;
        ::LOGGING.staticGet_logging().add_1(value);
        return this;
    }
    

    function contains_1(logType) {
        return ::jcall(::LOGGING.staticGet_logging(), "contains_1", ::jcall(logType, "toString_0"));
    }
    

    function toString_0() {
        return this.name;
    }
}


