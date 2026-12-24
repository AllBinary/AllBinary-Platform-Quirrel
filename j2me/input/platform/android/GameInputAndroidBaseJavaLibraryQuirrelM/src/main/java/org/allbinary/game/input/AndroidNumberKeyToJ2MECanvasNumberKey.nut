// Generated Code Do Not Modify
// package org.allbinary.game.input

::AndroidNumberKeyToJ2MECanvasNumberKey <- class(::JObject) {
    static jclassname = "AndroidNumberKeyToJ2MECanvasNumberKey";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidNumberKeyToJ2MECanvasNumberKey"];

    function initFields_AndroidNumberKeyToJ2MECanvasNumberKey() {
    }
    function staticGet_androidtoJavaMicroEditionKeyMap() {
        if (::AndroidNumberKeyToJ2MECanvasNumberKey.jclinitstate[0] != 3) {
            ::jclinit(::AndroidNumberKeyToJ2MECanvasNumberKey);
            if (!("AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap" in ::jstatic)) {
                ::jstatic["AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap"] <- null;
                ::jstatic["AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap"] <- ::jnewarray(17, 0);
            }
        }
        return ::jstatic["AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap"];
    }
    function staticSet_androidtoJavaMicroEditionKeyMap(value) {
        if (::AndroidNumberKeyToJ2MECanvasNumberKey.jclinitstate[0] != 3) ::jclinit(::AndroidNumberKeyToJ2MECanvasNumberKey);
        ::jstatic["AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidNumberKeyToJ2MECanvasNumberKey, ["androidtoJavaMicroEditionKeyMap"]);
    }
    

    function init_0() {
        if (::AndroidNumberKeyToJ2MECanvasNumberKey.jclinitstate[0] != 3) ::jclinit(::AndroidNumberKeyToJ2MECanvasNumberKey);
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_0(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM0() };
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_1(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM1() };
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_2(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM2() };
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_3(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM3() };
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_4(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM4() };
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_5(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM5() };
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_6(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM6() };
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_7(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM7() };
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_8(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM8() };
        { let jan1 = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap(); let jix1 = ::KeyEvent.staticGet_KEYCODE_9(); jan1[jix1] = ::Canvas.staticGet_KEY_NUM9() };
    }
    

    function jinit_AndroidNumberKeyToJ2MECanvasNumberKey_0() {
        if (::AndroidNumberKeyToJ2MECanvasNumberKey.jclinitstate[0] != 3) ::jclinit(::AndroidNumberKeyToJ2MECanvasNumberKey);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidNumberKeyToJ2MECanvasNumberKey();
        return this;
    }
    

    function getKey_1(key) {
        if (::AndroidNumberKeyToJ2MECanvasNumberKey.jclinitstate[0] != 3) ::jclinit(::AndroidNumberKeyToJ2MECanvasNumberKey);
        if ((key < ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap().len())) {
            local value = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[key];
            if ((value != 0)) {
                return value;
            }
        }
        return key;
    }
}


