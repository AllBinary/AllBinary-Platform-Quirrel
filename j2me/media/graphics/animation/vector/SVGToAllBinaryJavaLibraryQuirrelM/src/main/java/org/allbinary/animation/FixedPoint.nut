// Generated Code Do Not Modify
// package org.allbinary.animation

::FixedPoint <- class(::JObject) {
    static jclassname = "FixedPoint";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "FixedPoint"];
    ONE = 0;

    function initFields_FixedPoint() {
        this.ONE = ::jint(1 << (16 & 31));
    }

    function jinit_FixedPoint_0() {
        if (::FixedPoint.jclinitstate[0] != 3) ::jclinit(::FixedPoint);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FixedPoint();
        return this;
    }
    function staticGet_instance() {
        if (::FixedPoint.jclinitstate[0] != 3) {
            ::jclinit(::FixedPoint);
            if (!("FixedPoint.instance" in ::jstatic)) {
                ::jstatic["FixedPoint.instance"] <- null;
                ::jstatic["FixedPoint.instance"] <- ::FixedPoint().jinit_FixedPoint_0();
            }
        }
        return ::jstatic["FixedPoint.instance"];
    }
    function staticSet_instance(value) {
        if (::FixedPoint.jclinitstate[0] != 3) ::jclinit(::FixedPoint);
        ::jstatic["FixedPoint.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FixedPoint, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FixedPoint.staticGet_instance();
    }
    

    // jquirrel overload: double
    function toFixed_1_jo1(val) {
        return ::jd2i(((val * 65536.0)));
    }
    

    // jquirrel overload: float
    function toFixed_1_jo2(val) {
        return ::jd2i((::jtofloat(val * ::jtofloat(65536.0))));
    }

    // Quirrel: Java overloads of toFixed_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function toFixed_1(jarg0) {
        if (::jquirreloverload([jarg0], "double")) return this.toFixed_1_jo1(jarg0);
        return this.toFixed_1_jo2(jarg0);
    }
    

    function mul_2(a, b) {
        return ::jint(((((a * b)) >> (16 & 63))));
    }
    

    function div_2(a, b) {
        return ::jint((::jldiv((((a) << (16 & 63))), b)));
    }
    

    function toInt_1(fixed) {
        return (fixed >> (16 & 31));
    }
}


