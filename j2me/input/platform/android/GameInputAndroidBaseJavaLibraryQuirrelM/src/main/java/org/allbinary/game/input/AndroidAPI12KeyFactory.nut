// Generated Code Do Not Modify
// package org.allbinary.game.input

::AndroidAPI12KeyFactory <- class(::AndroidAPI9KeyFactory) {
    static jclassname = "AndroidAPI12KeyFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidAPI12KeyFactory"];

    function initFields_AndroidAPI12KeyFactory() {
    }
    function staticGet_instance12() {
        if (::AndroidAPI12KeyFactory.jclinitstate[0] != 3) {
            ::jclinit(::AndroidAPI12KeyFactory);
            if (!("AndroidAPI12KeyFactory.instance12" in ::jstatic)) {
                ::jstatic["AndroidAPI12KeyFactory.instance12"] <- null;
                ::jstatic["AndroidAPI12KeyFactory.instance12"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["AndroidAPI12KeyFactory.instance12"];
    }
    function staticSet_instance12(value) {
        if (::AndroidAPI12KeyFactory.jclinitstate[0] != 3) ::jclinit(::AndroidAPI12KeyFactory);
        ::jstatic["AndroidAPI12KeyFactory.instance12"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidAPI12KeyFactory, ["instance12"]);
    }
    

    function getAPI12Instance_0() {
        if (::AndroidAPI12KeyFactory.jclinitstate[0] != 3) ::jclinit(::AndroidAPI12KeyFactory);
        if ((::AndroidAPI12KeyFactory.staticGet_instance12() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::AndroidAPI12KeyFactory.staticSet_instance12(::AndroidAPI12KeyFactory().jinit_AndroidAPI12KeyFactory_0());
        }
        return ::AndroidAPI12KeyFactory.staticGet_instance12();
    }
    

    function jinit_AndroidAPI12KeyFactory_0() {
        if (::AndroidAPI12KeyFactory.jclinitstate[0] != 3) ::jclinit(::AndroidAPI12KeyFactory);
        ::AndroidAPI9KeyFactory.jinit_AndroidAPI9KeyFactory_0.call(this);
        this.initFields_AndroidAPI12KeyFactory();
        this.KEYCODE_BUTTON_1 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_1(), "BUTTON 1");
        this.KEYCODE_BUTTON_10 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_10(), "BUTTON 10");
        this.KEYCODE_BUTTON_11 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_11(), "BUTTON 11");
        this.KEYCODE_BUTTON_12 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_12(), "BUTTON 12");
        this.KEYCODE_BUTTON_13 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_13(), "BUTTON 13");
        this.KEYCODE_BUTTON_14 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_14(), "BUTTON 14");
        this.KEYCODE_BUTTON_15 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_15(), "BUTTON 15");
        this.KEYCODE_BUTTON_16 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_16(), "BUTTON 16");
        this.KEYCODE_BUTTON_2 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_2(), "BUTTON 2");
        this.KEYCODE_BUTTON_3 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_3(), "BUTTON 3");
        this.KEYCODE_BUTTON_4 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_4(), "BUTTON 4");
        this.KEYCODE_BUTTON_5 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_5(), "BUTTON 5");
        this.KEYCODE_BUTTON_6 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_6(), "BUTTON 6");
        this.KEYCODE_BUTTON_7 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_7(), "BUTTON 7");
        this.KEYCODE_BUTTON_8 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_8(), "BUTTON 8");
        this.KEYCODE_BUTTON_9 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_9(), "BUTTON 9");
        return this;
    }
}


