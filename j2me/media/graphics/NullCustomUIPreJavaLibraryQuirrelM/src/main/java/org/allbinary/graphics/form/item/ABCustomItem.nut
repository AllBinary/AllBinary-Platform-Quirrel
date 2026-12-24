// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item

::ABCustomItem <- class(::JObject) {
    static jclassname = "ABCustomItem";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";
    static jclinitstate = [0, "ABCustomItem"];

    function initFields_ABCustomItem() {
    }
    function staticGet_NULL_CUSTOM_ITEM() {
        if (::ABCustomItem.jclinitstate[0] != 3) {
            ::jclinit(::ABCustomItem);
            if (!("ABCustomItem.NULL_CUSTOM_ITEM" in ::jstatic)) {
                ::jstatic["ABCustomItem.NULL_CUSTOM_ITEM"] <- null;
                ::jstatic["ABCustomItem.NULL_CUSTOM_ITEM"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["ABCustomItem.NULL_CUSTOM_ITEM"];
    }
    function staticSet_NULL_CUSTOM_ITEM(value) {
        if (::ABCustomItem.jclinitstate[0] != 3) ::jclinit(::ABCustomItem);
        ::jstatic["ABCustomItem.NULL_CUSTOM_ITEM"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ABCustomItem, ["NULL_CUSTOM_ITEM"]);
    }
    

    function getNullInstance_0() {
        if (::ABCustomItem.jclinitstate[0] != 3) ::jclinit(::ABCustomItem);
        if ((::ABCustomItem.staticGet_NULL_CUSTOM_ITEM() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::ABCustomItem.staticSet_NULL_CUSTOM_ITEM(::ABCustomItem().jinit_ABCustomItem_3(::StringUtil.getInstance_0().EMPTY_STRING, ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE));
        }
        return ::ABCustomItem.staticGet_NULL_CUSTOM_ITEM();
    }
    

    function jinit_ABCustomItem_3(label, backgroundBasicColor, foregroundBasicColor) {
        if (::ABCustomItem.jclinitstate[0] != 3) ::jclinit(::ABCustomItem);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ABCustomItem();
        return this;
    }
    

    function setOwner_1(owner) {
    }
    

    function paintXY_3(graphics, x, y) {
    }
    

    function paintUnselected_3(graphics, x, y) {
    }
    

    function isFocusable_0() {
        return false;
    }
    

    function getLabel_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function setLabel_1(label) {
    }
    

    function getHeight_0() {
        return 0;
    }
    

    function setHeight_1(height) {
    }
    

    function getValue_0() {
        return ::jtofloat(0.0);
    }
    

    function setValue_1(value) {
    }
    

    function getMinimumWidth_0() {
        return 0;
    }
    

    function getMinimumHeight_0() {
        return 0;
    }
    

    function preMeasurement_1(graphics) {
    }
}


