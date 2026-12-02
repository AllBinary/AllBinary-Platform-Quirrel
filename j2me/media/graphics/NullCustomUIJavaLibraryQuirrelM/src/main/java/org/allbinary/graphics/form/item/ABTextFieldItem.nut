// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item

::ABTextFieldItem <- class(::ABTextItem) {
    static jclassname = "ABTextFieldItem";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";
    font = null;

    function initFields_ABTextFieldItem() {
        ;
    }
    

    function jinit_ABTextFieldItem_10(canvas, visitor, label, value, maxSize, layout, altText, font, backgroundBasicColor, foregroundBasicColor) {
        ::ABTextItem.jinit_ABTextItem_5.call(this, label, layout, altText, backgroundBasicColor, foregroundBasicColor);
        this.initFields_ABTextFieldItem();
        this.font = font;
        return this;
    }
    

    function getLabel_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function setLabel_1(label) {
    }
    

    function getString_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function setString_1(string) {
    }
    

    function setFocus_1(state) {
    }
    

    function getFontHeight_0() {
        return this.font.getHeight_0();
    }
    

    function setBackgroundBasicColorP_1(basicColor) {
    }
    

    function setForegroundBasicColorP_1(basicColor) {
    }
}


