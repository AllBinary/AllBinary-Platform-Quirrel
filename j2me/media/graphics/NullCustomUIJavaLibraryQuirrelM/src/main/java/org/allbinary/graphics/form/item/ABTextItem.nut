// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item

::ABTextItem <- class(::CustomCustomItem) {
    static jclassname = "ABTextItem";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ABCustomItemInterface ";

    function initFields_ABTextItem() {
    }
    

    function jinit_ABTextItem_5(label, layout, altText, backgroundBasicColor, foregroundBasicColor) {
        ::CustomCustomItem.jinit_CustomCustomItem_3.call(this, label, backgroundBasicColor, foregroundBasicColor);
        this.initFields_ABTextItem();
        return this;
    }
    

    function keyPressed_1(keyCode) {
    }
    

    function paintUnselected_3(graphics, x, y) {
    }
    

    function getLabelStringComponent_0() {
        return ::ABStringComponent.staticGet_NULL_STRING_COMPONENT();
    }
    

    function getMinimumWidth_0() {
        return ::CustomCustomItem.getMinimumWidth_0.call(this);
    }
    

    function getMinimumHeight_0() {
        return ::CustomCustomItem.getMinimumHeight_0.call(this);
    }
    

    function getLabel_0() {
        return ::CustomCustomItem.getLabel_0.call(this);
    }
    

    function paintXY_3(graphics, x, y) {
        ::CustomCustomItem.paintXY_3.call(this, graphics, x, y);
    }
}


