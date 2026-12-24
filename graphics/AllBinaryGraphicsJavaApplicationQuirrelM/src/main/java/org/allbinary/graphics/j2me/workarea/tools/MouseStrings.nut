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
// package org.allbinary.graphics.j2me.workarea.tools

::MouseStrings <- class(::JObject) {
    static jclassname = "MouseStrings";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " ";
    static jclinitstate = [0, "MouseStrings"];
    MOUSE_PRESSED = null;
    MOUSE_RELEASED = null;
    MOUSE_CLICKED = null;
    MOUSE_DRAGGED = null;
    MOUSE_MOVED = null;
    MOUSE_PRESSED_LABEL = null;
    MOUSE_RELEASED_LABEL = null;
    MOUSE_CLICKED_LABEL = null;
    MOUSE_DRAGGED_LABEL = null;
    MOUSE_MOVED_LABEL = null;

    function initFields_MouseStrings() {
        this.MOUSE_PRESSED = "mousePressed";
        this.MOUSE_RELEASED = "mouseReleased";
        this.MOUSE_CLICKED = "mouseClicked";
        this.MOUSE_DRAGGED = "mouseDragged";
        this.MOUSE_MOVED = "mouseMoved";
        this.MOUSE_PRESSED_LABEL = ("MousePressed" + ::CommonSeps.getInstance_0().COLON_SEP);
        this.MOUSE_RELEASED_LABEL = ("MouseReleased" + ::CommonSeps.getInstance_0().COLON_SEP);
        this.MOUSE_CLICKED_LABEL = ("MouseClicked" + ::CommonSeps.getInstance_0().COLON_SEP);
        this.MOUSE_DRAGGED_LABEL = ("MouseDragged" + ::CommonSeps.getInstance_0().COLON_SEP);
        this.MOUSE_MOVED_LABEL = ("MouseMoved" + ::CommonSeps.getInstance_0().COLON_SEP);
    }

    function jinit_MouseStrings_0() {
        if (::MouseStrings.jclinitstate[0] != 3) ::jclinit(::MouseStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MouseStrings();
        return this;
    }
    function staticGet_instance() {
        if (::MouseStrings.jclinitstate[0] != 3) {
            ::jclinit(::MouseStrings);
            if (!("MouseStrings.instance" in ::jstatic)) {
                ::jstatic["MouseStrings.instance"] <- null;
                ::jstatic["MouseStrings.instance"] <- ::MouseStrings().jinit_MouseStrings_0();
            }
        }
        return ::jstatic["MouseStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::MouseStrings.jclinitstate[0] != 3) ::jclinit(::MouseStrings);
        ::jstatic["MouseStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MouseStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MouseStrings.staticGet_instance();
    }
}


