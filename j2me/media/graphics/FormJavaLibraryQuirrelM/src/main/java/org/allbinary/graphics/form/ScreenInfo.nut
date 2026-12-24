// Generated Code Do Not Modify
// package org.allbinary.graphics.form

::ScreenInfo <- class(::JObject) {
    static jclassname = "ScreenInfo";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScreenInfo"];
    SMALL_WIDTH = 0;
    SMALL_HEIGHT = 0;
    MEDIUM_WIDTH = 0;
    MEDIUM_HEIGHT = 0;

    function initFields_ScreenInfo() {
        this.SMALL_WIDTH = 320;
        this.SMALL_HEIGHT = 240;
        this.MEDIUM_WIDTH = 800;
        this.MEDIUM_HEIGHT = 600;
    }

    function jinit_ScreenInfo_0() {
        if (::ScreenInfo.jclinitstate[0] != 3) ::jclinit(::ScreenInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScreenInfo();
        return this;
    }
    function staticGet_instance() {
        if (::ScreenInfo.jclinitstate[0] != 3) {
            ::jclinit(::ScreenInfo);
            if (!("ScreenInfo.instance" in ::jstatic)) {
                ::jstatic["ScreenInfo.instance"] <- null;
                ::jstatic["ScreenInfo.instance"] <- ::ScreenInfo().jinit_ScreenInfo_0();
            }
        }
        return ::jstatic["ScreenInfo.instance"];
    }
    function staticSet_instance(value) {
        if (::ScreenInfo.jclinitstate[0] != 3) ::jclinit(::ScreenInfo);
        ::jstatic["ScreenInfo.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScreenInfo, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ScreenInfo.staticGet_instance();
    }
}


