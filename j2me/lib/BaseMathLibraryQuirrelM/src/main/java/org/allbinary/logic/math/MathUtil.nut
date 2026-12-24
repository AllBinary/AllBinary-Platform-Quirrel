// Generated Code Do Not Modify
// package org.allbinary.logic.math

::MathUtil <- class(::JObject) {
    static jclassname = "MathUtil";
    static jpackage = "org.allbinary.logic.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "MathUtil"];
    ACCURACY = 0;

    function initFields_MathUtil() {
        this.ACCURACY = 100;
    }

    function jinit_MathUtil_0() {
        if (::MathUtil.jclinitstate[0] != 3) ::jclinit(::MathUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MathUtil();
        return this;
    }
    function staticGet_instance() {
        if (::MathUtil.jclinitstate[0] != 3) {
            ::jclinit(::MathUtil);
            if (!("MathUtil.instance" in ::jstatic)) {
                ::jstatic["MathUtil.instance"] <- null;
                ::jstatic["MathUtil.instance"] <- ::MathUtil().jinit_MathUtil_0();
            }
        }
        return ::jstatic["MathUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::MathUtil.jclinitstate[0] != 3) ::jclinit(::MathUtil);
        ::jstatic["MathUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MathUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MathUtil.staticGet_instance();
    }
    

    function getTotalDigits_1(digits) {
        local total = 0;
        while ((digits > 0)) {
            digits = (digits / 10);
            total += (total != 2147483647 ? 1 : -4294967295);
        }
        return total;
    }
    

    function sqrt_1(value) {
        if ((value <= 1)) {
            return value;
        }
        local accumulated = (value >> (1 & 31));
        local result = ((::jint(accumulated + (::jint(value / accumulated)))) >> (1 & 31));
        do {
            accumulated = result;
            result = ((::jint(accumulated + (::jint(value / accumulated)))) >> (1 & 31));
        } while ((accumulated > result));
        return accumulated;
    }
    

    function sqrtd_1(x) {
        if ((x == 0)) {
            return ::jtofloat(0.0);
        }
        if ((x < 0)) {
            return -::jtofloat(1.0);
        }
        local result = (x).tofloat();
        for (local index = 0; (index < this.ACCURACY); index++) {
            result = (((result + ((result != 0 ? ((x).tofloat()).tofloat() / result : ::jfdiv(((x).tofloat()).tofloat(), result))))) / (2.0).tofloat());
        }
        return result;
    }
    

    function abs_1(value) {
        return (((value < 0)) ? ::jint(-value) : value);
    }
    

    function abslong_1(value) {
        return (((value < 0)) ? -value : value);
    }
    

    function min_2(value, value2) {
        return (((value <= value2)) ? value : value2);
    }
    

    function max_2(value, value2) {
        return (((value >= value2)) ? value : value2);
    }
}


