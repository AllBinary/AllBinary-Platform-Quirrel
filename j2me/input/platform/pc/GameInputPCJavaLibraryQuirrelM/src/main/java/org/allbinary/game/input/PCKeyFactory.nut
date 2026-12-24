/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input

::PCKeyFactory <- class(::JObject) {
    static jclassname = "PCKeyFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "PCKeyFactory"];
    keyEventWrapper = null;
    UNKNOWN = null;
    ENTER = null;
    _A = null;
    _B = null;
    _C = null;
    _D = null;
    _E = null;
    _F = null;
    _G = null;
    _H = null;
    _I = null;
    _J = null;
    _K = null;
    _L = null;
    _M = null;
    _N = null;
    _O = null;
    _P = null;
    _Q = null;
    _R = null;
    _S = null;
    _T = null;
    _U = null;
    _V = null;
    _W = null;
    _X = null;
    _Y = null;
    _Z = null;
    a = null;
    b = null;
    c = null;
    d = null;
    e = null;
    f = null;
    g = null;
    h = null;
    i = null;
    j = null;
    k = null;
    l = null;
    m = null;
    n = null;
    o = null;
    p = null;
    q = null;
    r = null;
    s = null;
    t = null;
    u = null;
    v = null;
    w = null;
    x = null;
    y = null;
    z = null;
    ZERO = null;
    ONE = null;
    TWO = null;
    THREE = null;
    FOUR = null;
    FIVE = null;
    SIX = null;
    SEVEN = null;
    EIGHT = null;
    NINE = null;
    DPAD_UP = null;
    DPAD_DOWN = null;
    DPAD_LEFT = null;
    DPAD_RIGHT = null;
    DPAD_UP2 = null;
    DPAD_DOWN2 = null;
    DPAD_LEFT2 = null;
    DPAD_RIGHT2 = null;
    COMMA = null;
    SPACE = null;
    DEL = null;
    STAR = null;
    QUESTION = null;
    PERIOD = null;
    ESCAPE = null;
    BACK_SPACE = null;

    function initFields_PCKeyFactory() {
        this.keyEventWrapper = ::ABKeyEventWrapper.getInstance_0();
        this.UNKNOWN = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_UNDEFINED, "UNKNOWN");
        this.ENTER = ::PCGameKey().jinit_PCGameKey_2(5, "Enter");
        this._A = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_A, "A");
        this._B = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_B, "B");
        this._C = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_C, "C");
        this._D = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_D, "D");
        this._E = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_E, "E");
        this._F = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_F, "F");
        this._G = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_G, "G");
        this._H = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_H, "H");
        this._I = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_I, "I");
        this._J = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_J, "J");
        this._K = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_K, "K");
        this._L = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_L, "L");
        this._M = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_M, "M");
        this._N = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_N, "N");
        this._O = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_O, "O");
        this._P = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_P, "P");
        this._Q = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_Q, "Q");
        this._R = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_R, "R");
        this._S = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_S, "S");
        this._T = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_T, "T");
        this._U = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_U, "U");
        this._V = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_V, "V");
        this._W = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_W, "W");
        this._X = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_X, "X");
        this._Y = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_Y, "Y");
        this._Z = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_Z, "Z");
        this.a = ::PCGameKey().jinit_PCGameKey_2(97, "a");
        this.b = ::PCGameKey().jinit_PCGameKey_2(98, "b");
        this.c = ::PCGameKey().jinit_PCGameKey_2(99, "c");
        this.d = ::PCGameKey().jinit_PCGameKey_2(100, "d");
        this.e = ::PCGameKey().jinit_PCGameKey_2(101, "e");
        this.f = ::PCGameKey().jinit_PCGameKey_2(102, "f");
        this.g = ::PCGameKey().jinit_PCGameKey_2(103, "g");
        this.h = ::PCGameKey().jinit_PCGameKey_2(104, "h");
        this.i = ::PCGameKey().jinit_PCGameKey_2(105, "i");
        this.j = ::PCGameKey().jinit_PCGameKey_2(106, "j");
        this.k = ::PCGameKey().jinit_PCGameKey_2(107, "k");
        this.l = ::PCGameKey().jinit_PCGameKey_2(108, "l");
        this.m = ::PCGameKey().jinit_PCGameKey_2(109, "m");
        this.n = ::PCGameKey().jinit_PCGameKey_2(110, "n");
        this.o = ::PCGameKey().jinit_PCGameKey_2(111, "o");
        this.p = ::PCGameKey().jinit_PCGameKey_2(112, "p");
        this.q = ::PCGameKey().jinit_PCGameKey_2(113, "q");
        this.r = ::PCGameKey().jinit_PCGameKey_2(114, "r");
        this.s = ::PCGameKey().jinit_PCGameKey_2(115, "s");
        this.t = ::PCGameKey().jinit_PCGameKey_2(116, "t");
        this.u = ::PCGameKey().jinit_PCGameKey_2(117, "u");
        this.v = ::PCGameKey().jinit_PCGameKey_2(118, "v");
        this.w = ::PCGameKey().jinit_PCGameKey_2(119, "w");
        this.x = ::PCGameKey().jinit_PCGameKey_2(120, ::PositionStrings.getInstance_0().X);
        this.y = ::PCGameKey().jinit_PCGameKey_2(121, ::PositionStrings.getInstance_0().Y);
        this.z = ::PCGameKey().jinit_PCGameKey_2(122, "z");
        this.ZERO = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_0, ::CommonPhoneStrings.getInstance_0().ZERO);
        this.ONE = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_1, ::CommonPhoneStrings.getInstance_0().ONE);
        this.TWO = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_2, ::CommonPhoneStrings.getInstance_0().TWO);
        this.THREE = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_3, ::CommonPhoneStrings.getInstance_0().THREE);
        this.FOUR = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_4, ::CommonPhoneStrings.getInstance_0().FOUR);
        this.FIVE = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_5, ::CommonPhoneStrings.getInstance_0().FIVE);
        this.SIX = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_6, ::CommonPhoneStrings.getInstance_0().SIX);
        this.SEVEN = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_7, ::CommonPhoneStrings.getInstance_0().SEVEN);
        this.EIGHT = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_8, ::CommonPhoneStrings.getInstance_0().EIGHT);
        this.NINE = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_9, ::CommonPhoneStrings.getInstance_0().NINE);
        this.DPAD_UP = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_UP, ::CommonPhoneStrings.getInstance_0().UP);
        this.DPAD_DOWN = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_DOWN, ::CommonPhoneStrings.getInstance_0().DOWN);
        this.DPAD_LEFT = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_LEFT, ::CommonPhoneStrings.getInstance_0().LEFT);
        this.DPAD_RIGHT = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_RIGHT, ::CommonPhoneStrings.getInstance_0().RIGHT);
        this.DPAD_UP2 = this.DPAD_UP;
        this.DPAD_DOWN2 = this.DPAD_DOWN;
        this.DPAD_LEFT2 = this.DPAD_LEFT;
        this.DPAD_RIGHT2 = this.DPAD_RIGHT;
        this.COMMA = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_COMMA, "COMMA");
        this.SPACE = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_SPACE, "SPACE");
        this.DEL = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_DELETE, "DEL");
        this.STAR = ::PCGameKey().jinit_PCGameKey_2(42, ::CommonPhoneStrings.getInstance_0().STAR);
        this.QUESTION = ::PCGameKey().jinit_PCGameKey_2(47, "?");
        this.PERIOD = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_PERIOD, ::CommonSeps.getInstance_0().PERIOD);
        this.ESCAPE = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_ESCAPE, "Esc");
        this.BACK_SPACE = ::PCGameKey().jinit_PCGameKey_2(this.keyEventWrapper.VK_BACK_SPACE, "Backspace");
    }

    function jinit_PCKeyFactory_0() {
        if (::PCKeyFactory.jclinitstate[0] != 3) ::jclinit(::PCKeyFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PCKeyFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::PCKeyFactory.jclinitstate[0] != 3) {
            ::jclinit(::PCKeyFactory);
            if (!("PCKeyFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["PCKeyFactory.SINGLETON"] <- null;
                ::jstatic["PCKeyFactory.SINGLETON"] <- ::PCKeyFactory().jinit_PCKeyFactory_0();
            }
        }
        return ::jstatic["PCKeyFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::PCKeyFactory.jclinitstate[0] != 3) ::jclinit(::PCKeyFactory);
        ::jstatic["PCKeyFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PCKeyFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::PCKeyFactory.staticGet_SINGLETON();
    }
    

    function isSubmission_1(input) {
        if ((input == this.ENTER)) {
            return true;
        }
        return false;
    }
    

    function isDelete_1(input) {
        if ((input == this.DEL)) {
            return true;
        }
        return false;
    }
    

    function isBackSpace_1(input) {
        if ((input == this.BACK_SPACE)) {
            return true;
        }
        return false;
    }
    

    function isUp_1(input) {
        if (((input == this.DPAD_UP) || (input == this.DPAD_UP2))) {
            return true;
        }
        return false;
    }
    

    function isDown_1(input) {
        if (((input == this.DPAD_DOWN) || (input == this.DPAD_DOWN2))) {
            return true;
        }
        return false;
    }
    

    function isLeft_1(input) {
        if (((input == this.DPAD_LEFT) || (input == this.DPAD_LEFT2))) {
            return true;
        }
        return false;
    }
    

    function isRight_1(input) {
        if (((input == this.DPAD_RIGHT) || (input == this.DPAD_RIGHT2))) {
            return true;
        }
        return false;
    }
    

    function isEnter_1(input) {
        if ((input == this.ENTER)) {
            return true;
        }
        return false;
    }
}


