// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item

::ABStringComponent <- class(::JObject) {
    static jclassname = "ABStringComponent";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";
    static jclinitstate = [0, "ABStringComponent"];

    function initFields_ABStringComponent() {
    }
    function staticGet_NULL_STRING_COMPONENT() {
        if (::ABStringComponent.jclinitstate[0] != 3) {
            ::jclinit(::ABStringComponent);
            if (!("ABStringComponent.NULL_STRING_COMPONENT" in ::jstatic)) {
                ::jstatic["ABStringComponent.NULL_STRING_COMPONENT"] <- null;
                ::jstatic["ABStringComponent.NULL_STRING_COMPONENT"] <- ::ABStringComponent().jinit_ABStringComponent_2(::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE);
            }
        }
        return ::jstatic["ABStringComponent.NULL_STRING_COMPONENT"];
    }
    function staticSet_NULL_STRING_COMPONENT(value) {
        if (::ABStringComponent.jclinitstate[0] != 3) ::jclinit(::ABStringComponent);
        ::jstatic["ABStringComponent.NULL_STRING_COMPONENT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ABStringComponent, ["NULL_STRING_COMPONENT"]);
    }
    

    function getBackgroundBasicColor_0() {
        return ::BasicColorFactory.getInstance_0().WHITE;
    }
    

    function jinit_ABStringComponent_2(backgroundBasicColor, foregroundBasicColor) {
        if (::ABStringComponent.jclinitstate[0] != 3) ::jclinit(::ABStringComponent);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ABStringComponent();
        return this;
    }
    

    function getForegroundBasicColor_0() {
        return ::BasicColorFactory.getInstance_0().WHITE;
    }
    

    function setForegroundBasicColor_1(foregroundBasicColor) {
    }
}


