// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item

::CustomCustomItem <- class(::ABCustomItem) {
    static jclassname = "CustomCustomItem";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " UpdateMyFontInterface ";
    updateMyFontProcessor = null;
    myFontProcessor = null;

    function initFields_CustomCustomItem() {
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function jinit_CustomCustomItem_3(label, backgroundBasicColor, foregroundBasicColor) {
        ::ABCustomItem.jinit_ABCustomItem_3.call(this, label, backgroundBasicColor, foregroundBasicColor);
        this.initFields_CustomCustomItem();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
    }
}


