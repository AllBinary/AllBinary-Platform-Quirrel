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
    static jclinitstate = [0, "LOGGING"];
    name = null;

    function initFields_LOGGING() {
        ;
    }
    function staticGet_logging() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.logging" in ::jstatic)) {
                ::jstatic["LOGGING.logging"] <- null;
                ::jstatic["LOGGING.logging"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        }
        return ::jstatic["LOGGING.logging"];
    }
    function staticSet_logging(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.logging"] <- value;
        return value;
    };
    function staticGet_GRAPHICSPAINT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.GRAPHICSPAINT" in ::jstatic)) {
                ::jstatic["LOGGING.GRAPHICSPAINT"] <- null;
                ::jstatic["LOGGING.GRAPHICSPAINT"] <- ::LOGGING().jinit_LOGGING_1("Graphics Paint");
            }
        }
        return ::jstatic["LOGGING.GRAPHICSPAINT"];
    }
    function staticSet_GRAPHICSPAINT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.GRAPHICSPAINT"] <- value;
        return value;
    };
    function staticGet_GRAPHICSCREATION() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.GRAPHICSCREATION" in ::jstatic)) {
                ::jstatic["LOGGING.GRAPHICSCREATION"] <- null;
                ::jstatic["LOGGING.GRAPHICSCREATION"] <- ::LOGGING().jinit_LOGGING_1("Graphics Creation");
            }
        }
        return ::jstatic["LOGGING.GRAPHICSCREATION"];
    }
    function staticSet_GRAPHICSCREATION(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.GRAPHICSCREATION"] <- value;
        return value;
    };
    function staticGet_GRAPHICSDELETION() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.GRAPHICSDELETION" in ::jstatic)) {
                ::jstatic["LOGGING.GRAPHICSDELETION"] <- null;
                ::jstatic["LOGGING.GRAPHICSDELETION"] <- ::LOGGING().jinit_LOGGING_1("Graphics Deletion");
            }
        }
        return ::jstatic["LOGGING.GRAPHICSDELETION"];
    }
    function staticSet_GRAPHICSDELETION(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.GRAPHICSDELETION"] <- value;
        return value;
    };
    function staticGet_LOADINGERROR() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.LOADINGERROR" in ::jstatic)) {
                ::jstatic["LOGGING.LOADINGERROR"] <- null;
                ::jstatic["LOGGING.LOADINGERROR"] <- ::LOGGING().jinit_LOGGING_1("Loading Error");
            }
        }
        return ::jstatic["LOGGING.LOADINGERROR"];
    }
    function staticSet_LOADINGERROR(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.LOADINGERROR"] <- value;
        return value;
    };
    function staticGet_MENUEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.MENUEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.MENUEVENT"] <- null;
                ::jstatic["LOGGING.MENUEVENT"] <- ::LOGGING().jinit_LOGGING_1("Menu Action Event");
            }
        }
        return ::jstatic["LOGGING.MENUEVENT"];
    }
    function staticSet_MENUEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.MENUEVENT"] <- value;
        return value;
    };
    function staticGet_MOUSEEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.MOUSEEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.MOUSEEVENT"] <- null;
                ::jstatic["LOGGING.MOUSEEVENT"] <- ::LOGGING().jinit_LOGGING_1("Mouse Action Event");
            }
        }
        return ::jstatic["LOGGING.MOUSEEVENT"];
    }
    function staticSet_MOUSEEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.MOUSEEVENT"] <- value;
        return value;
    };
    function staticGet_KEYEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.KEYEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.KEYEVENT"] <- null;
                ::jstatic["LOGGING.KEYEVENT"] <- ::LOGGING().jinit_LOGGING_1("Keyboard Action Event");
            }
        }
        return ::jstatic["LOGGING.KEYEVENT"];
    }
    function staticSet_KEYEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.KEYEVENT"] <- value;
        return value;
    };
    function staticGet_ACTIONEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.ACTIONEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.ACTIONEVENT"] <- null;
                ::jstatic["LOGGING.ACTIONEVENT"] <- ::LOGGING().jinit_LOGGING_1("Action Event");
            }
        }
        return ::jstatic["LOGGING.ACTIONEVENT"];
    }
    function staticSet_ACTIONEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.ACTIONEVENT"] <- value;
        return value;
    };
    function staticGet_ADJUSTMENTEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.ADJUSTMENTEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.ADJUSTMENTEVENT"] <- null;
                ::jstatic["LOGGING.ADJUSTMENTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Adjustment Action Event");
            }
        }
        return ::jstatic["LOGGING.ADJUSTMENTEVENT"];
    }
    function staticSet_ADJUSTMENTEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.ADJUSTMENTEVENT"] <- value;
        return value;
    };
    function staticGet_COMPONENTEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.COMPONENTEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.COMPONENTEVENT"] <- null;
                ::jstatic["LOGGING.COMPONENTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Component Action Event");
            }
        }
        return ::jstatic["LOGGING.COMPONENTEVENT"];
    }
    function staticSet_COMPONENTEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.COMPONENTEVENT"] <- value;
        return value;
    };
    function staticGet_CONTAINEREVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.CONTAINEREVENT" in ::jstatic)) {
                ::jstatic["LOGGING.CONTAINEREVENT"] <- null;
                ::jstatic["LOGGING.CONTAINEREVENT"] <- ::LOGGING().jinit_LOGGING_1("Container Action Event");
            }
        }
        return ::jstatic["LOGGING.CONTAINEREVENT"];
    }
    function staticSet_CONTAINEREVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.CONTAINEREVENT"] <- value;
        return value;
    };
    function staticGet_FOCUSEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.FOCUSEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.FOCUSEVENT"] <- null;
                ::jstatic["LOGGING.FOCUSEVENT"] <- ::LOGGING().jinit_LOGGING_1("Focus Action Event");
            }
        }
        return ::jstatic["LOGGING.FOCUSEVENT"];
    }
    function staticSet_FOCUSEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.FOCUSEVENT"] <- value;
        return value;
    };
    function staticGet_HIERARCHYEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.HIERARCHYEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.HIERARCHYEVENT"] <- null;
                ::jstatic["LOGGING.HIERARCHYEVENT"] <- ::LOGGING().jinit_LOGGING_1("Hierarchy Action Event");
            }
        }
        return ::jstatic["LOGGING.HIERARCHYEVENT"];
    }
    function staticSet_HIERARCHYEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.HIERARCHYEVENT"] <- value;
        return value;
    };
    function staticGet_INPUTEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.INPUTEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.INPUTEVENT"] <- null;
                ::jstatic["LOGGING.INPUTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Input Action Event");
            }
        }
        return ::jstatic["LOGGING.INPUTEVENT"];
    }
    function staticSet_INPUTEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.INPUTEVENT"] <- value;
        return value;
    };
    function staticGet_INVOCATIONEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.INVOCATIONEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.INVOCATIONEVENT"] <- null;
                ::jstatic["LOGGING.INVOCATIONEVENT"] <- ::LOGGING().jinit_LOGGING_1("Invocation Action Event");
            }
        }
        return ::jstatic["LOGGING.INVOCATIONEVENT"];
    }
    function staticSet_INVOCATIONEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.INVOCATIONEVENT"] <- value;
        return value;
    };
    function staticGet_ITEMEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.ITEMEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.ITEMEVENT"] <- null;
                ::jstatic["LOGGING.ITEMEVENT"] <- ::LOGGING().jinit_LOGGING_1("Item Action Event");
            }
        }
        return ::jstatic["LOGGING.ITEMEVENT"];
    }
    function staticSet_ITEMEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.ITEMEVENT"] <- value;
        return value;
    };
    function staticGet_PAINTEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.PAINTEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.PAINTEVENT"] <- null;
                ::jstatic["LOGGING.PAINTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Paint Action Event");
            }
        }
        return ::jstatic["LOGGING.PAINTEVENT"];
    }
    function staticSet_PAINTEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.PAINTEVENT"] <- value;
        return value;
    };
    function staticGet_TEXTEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.TEXTEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.TEXTEVENT"] <- null;
                ::jstatic["LOGGING.TEXTEVENT"] <- ::LOGGING().jinit_LOGGING_1("Text Action Event");
            }
        }
        return ::jstatic["LOGGING.TEXTEVENT"];
    }
    function staticSet_TEXTEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.TEXTEVENT"] <- value;
        return value;
    };
    function staticGet_WINDOWEVENT() {
        if (::LOGGING.jclinitstate[0] != 3) {
            ::jclinit(::LOGGING);
            if (!("LOGGING.WINDOWEVENT" in ::jstatic)) {
                ::jstatic["LOGGING.WINDOWEVENT"] <- null;
                ::jstatic["LOGGING.WINDOWEVENT"] <- ::LOGGING().jinit_LOGGING_1("Window Action Event");
            }
        }
        return ::jstatic["LOGGING.WINDOWEVENT"];
    }
    function staticSet_WINDOWEVENT(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::jstatic["LOGGING.WINDOWEVENT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LOGGING, ["logging", "GRAPHICSPAINT", "GRAPHICSCREATION", "GRAPHICSDELETION", "LOADINGERROR", "MENUEVENT", "MOUSEEVENT", "KEYEVENT", "ACTIONEVENT", "ADJUSTMENTEVENT", "COMPONENTEVENT", "CONTAINEREVENT", "FOCUSEVENT", "HIERARCHYEVENT", "INPUTEVENT", "INVOCATIONEVENT", "ITEMEVENT", "PAINTEVENT", "TEXTEVENT", "WINDOWEVENT"]);
    }
    

    function jinit_LOGGING_1(value) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LOGGING();
        this.name = value;
        ::LOGGING.staticGet_logging().add_1(value);
        return this;
    }
    

    function contains_1(logType) {
        if (::LOGGING.jclinitstate[0] != 3) ::jclinit(::LOGGING);
        return ::jcall(::LOGGING.staticGet_logging(), "contains_1", ::jcall(logType, "toString_0"));
    }
    

    function toString_0() {
        return this.name;
    }
}


