// Generated Code Do Not Modify
// package org.allbinary.game.input

::AndroidAPI9KeyFactory <- class(::AndroidKeyFactory) {
    static jclassname = "AndroidAPI9KeyFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidAPI9KeyFactory"];

    function initFields_AndroidAPI9KeyFactory() {
    }
    function staticGet_instance() {
        if (::AndroidAPI9KeyFactory.jclinitstate[0] != 3) {
            ::jclinit(::AndroidAPI9KeyFactory);
            if (!("AndroidAPI9KeyFactory.instance" in ::jstatic)) {
                ::jstatic["AndroidAPI9KeyFactory.instance"] <- null;
                ::jstatic["AndroidAPI9KeyFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["AndroidAPI9KeyFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AndroidAPI9KeyFactory.jclinitstate[0] != 3) ::jclinit(::AndroidAPI9KeyFactory);
        ::jstatic["AndroidAPI9KeyFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidAPI9KeyFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::AndroidAPI9KeyFactory.jclinitstate[0] != 3) ::jclinit(::AndroidAPI9KeyFactory);
        if ((::AndroidAPI9KeyFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::AndroidAPI9KeyFactory.staticSet_instance(::AndroidAPI9KeyFactory().jinit_AndroidAPI9KeyFactory_0());
        }
        return ::AndroidAPI9KeyFactory.staticGet_instance();
    }
    

    function jinit_AndroidAPI9KeyFactory_0() {
        if (::AndroidAPI9KeyFactory.jclinitstate[0] != 3) ::jclinit(::AndroidAPI9KeyFactory);
        ::AndroidKeyFactory.jinit_AndroidKeyFactory_0.call(this);
        this.initFields_AndroidAPI9KeyFactory();
        this.KEYCODE_BUTTON_L1 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_L1(), "BUTTON L1");
        this.KEYCODE_BUTTON_R1 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_R1(), "BUTTON R1");
        this.KEYCODE_BUTTON_THUMBR = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_THUMBR(), "BUTTON THUMBR");
        this.KEYCODE_BUTTON_THUMBL = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_THUMBL(), "BUTTON THUMBL");
        this.KEYCODE_BUTTON_START = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_START(), "BUTTON START");
        this.KEYCODE_BUTTON_MODE = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_MODE(), "BUTTON MODE");
        this.KEYCODE_BUTTON_B = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_B(), "BUTTON B");
        this.KEYCODE_BUTTON_A = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_A(), "BUTTON A");
        this.KEYCODE_BUTTON_X = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_X(), "BUTTON X");
        this.KEYCODE_BUTTON_Y = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_Y(), "BUTTON Y");
        this.KEYCODE_BUTTON_L2 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_L2(), "BUTTON L2");
        this.KEYCODE_BUTTON_R2 = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_R2(), "BUTTON R2");
        this.KEYCODE_BUTTON_SELECT = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_SELECT(), "BUTTON SELECT");
        this.KEYCODE_BUTTON_C = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_C(), "BUTTON C");
        this.KEYCODE_BUTTON_Z = ::AndroidGameKey().jinit_AndroidGameKey_2(::KeyEvent.staticGet_KEYCODE_BUTTON_Z(), "BUTTON Z");
        return this;
    }
}


