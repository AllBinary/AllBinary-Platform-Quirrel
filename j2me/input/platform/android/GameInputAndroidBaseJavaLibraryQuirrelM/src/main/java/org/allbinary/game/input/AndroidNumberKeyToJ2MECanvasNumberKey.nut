// Generated Code Do Not Modify
// package org.allbinary.game.input

::AndroidNumberKeyToJ2MECanvasNumberKey <- class(::JObject) {
    static jclassname = "AndroidNumberKeyToJ2MECanvasNumberKey";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_AndroidNumberKeyToJ2MECanvasNumberKey() {
    }
    function staticGet_androidtoJavaMicroEditionKeyMap() {
        if (!("AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap" in ::jstatic)) {
            ::jstatic["AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap"] <- null;
            ::jstatic["AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap"] <- ::jnewarray(17, 0);
        }
        return ::jstatic["AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap"];
    }
    function staticSet_androidtoJavaMicroEditionKeyMap(value) {
        ::jstatic["AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap"] <- value;
        return value;
    };
    

    function init_0() {
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_0()] = ::Canvas.staticGet_KEY_NUM0();
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_1()] = ::Canvas.staticGet_KEY_NUM1();
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_2()] = ::Canvas.staticGet_KEY_NUM2();
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_3()] = ::Canvas.staticGet_KEY_NUM3();
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_4()] = ::Canvas.staticGet_KEY_NUM4();
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_5()] = ::Canvas.staticGet_KEY_NUM5();
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_6()] = ::Canvas.staticGet_KEY_NUM6();
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_7()] = ::Canvas.staticGet_KEY_NUM7();
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_8()] = ::Canvas.staticGet_KEY_NUM8();
        ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[::KeyEvent.staticGet_KEYCODE_9()] = ::Canvas.staticGet_KEY_NUM9();
    }
    

    function jinit_AndroidNumberKeyToJ2MECanvasNumberKey_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidNumberKeyToJ2MECanvasNumberKey();
        return this;
    }
    

    function getKey_1(key) {
        if ((key < ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap().len())) {
            local value = ::AndroidNumberKeyToJ2MECanvasNumberKey.staticGet_androidtoJavaMicroEditionKeyMap()[key];
            if ((value != 0)) {
                return value;
            }
        }
        return key;
    }
}


