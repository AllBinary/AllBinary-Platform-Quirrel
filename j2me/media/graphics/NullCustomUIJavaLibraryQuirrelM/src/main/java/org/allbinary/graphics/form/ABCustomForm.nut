// Generated Code Do Not Modify
// package org.allbinary.graphics.form

::ABCustomForm <- class(::CustomScreen) {
    static jclassname = "ABCustomForm";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;

    function initFields_ABCustomForm() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_ABCustomForm_4(title, items, backgroundBasicColor, foregroundBasicColor) {
        ::CustomScreen.jinit_CustomScreen_0.call(this);
        this.initFields_ABCustomForm();
        return this;
    }
    

    function getAllitems_0() {
        return ::jnewarray(0, null);
    }
    

    function size_0() {
        return 0;
    }
    

    function setSelectedIndex_1(index) {
    }
    

    function getSelectedIndex_0() {
        return 0;
    }
    

    function deleteAll_0() {
    }
    

    function delete_1(itemNum) {
    }
    

    function append_1(item) {
        return ::jint(-1);
    }
    

    function insert_2(itemNum, item) {
    }
    

    function set_2(itemNum, item) {
    }
    

    function get_1(itemNum) {
        return ::ABCustomItem.getNullInstance_0();
    }
    

    function getWidth_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function paint_1(graphics) {
    }
    

    function getTitle_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
}


