// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item

::ABCustomGaugeItem <- class(::ABCustomItem) {
    static jclassname = "ABCustomGaugeItem";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";

    function initFields_ABCustomGaugeItem() {
    }
    function staticGet_NULL_GAUGE_ITEM() {
        if (!("ABCustomGaugeItem.NULL_GAUGE_ITEM" in ::jstatic)) {
            ::jstatic["ABCustomGaugeItem.NULL_GAUGE_ITEM"] <- null;
            ::jstatic["ABCustomGaugeItem.NULL_GAUGE_ITEM"] <- ::ABCustomGaugeItem().jinit_ABCustomGaugeItem_5(::StringUtil.getInstance_0().EMPTY_STRING, 1, 0, ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE);
        }
        return ::jstatic["ABCustomGaugeItem.NULL_GAUGE_ITEM"];
    }
    function staticSet_NULL_GAUGE_ITEM(value) {
        ::jstatic["ABCustomGaugeItem.NULL_GAUGE_ITEM"] <- value;
        return value;
    };
    

    function jinit_ABCustomGaugeItem_5(label, maxValue, initialValue, backgroundBasicColor, foregroundBasicColor) {
        ::ABCustomItem.jinit_ABCustomItem_3.call(this, label, backgroundBasicColor, foregroundBasicColor);
        this.initFields_ABCustomGaugeItem();
        return this;
    }
}


