// Generated Code Do Not Modify
// package org.allbinary.game.input

::AndroidGameKey <- class(::Input) {
    static jclassname = "AndroidGameKey";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_AndroidGameKey() {
    }
    

    function jinit_AndroidGameKey_2(keyCode, name) {
        ::Input.jinit_Input_2.call(this, keyCode, name);
        this.initFields_AndroidGameKey();
        local inputFactory = ::InputFactory.getInstance_0();
        inputFactory.inputIntegerArray[this.getId_0()] = this;
        return this;
    }
    

    function toString_0() {
        return ("AndroidGameKey: " + ::Input.toString_0.call(this));
    }
    

    function getString_1(keyCode) {
        local input = ::InputFactory.getInstance_0().getInstanceById_1(keyCode);
        if ((input != null)) {
            return ::jcall(input, "getName_0");
        } else {
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        }
    }
}


