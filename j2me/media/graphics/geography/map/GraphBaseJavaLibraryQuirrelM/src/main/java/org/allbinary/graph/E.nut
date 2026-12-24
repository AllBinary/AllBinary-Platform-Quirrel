// Generated Code Do Not Modify
// package org.allbinary.graph

::E <- class(::JObject) {
    static jclassname = "E";
    static jpackage = "org.allbinary.graph";
    static jinterfaces = " ";
    static jclinitstate = [0, "E"];

    function initFields_E() {
    }

    function jinit_E_0() {
        if (::E.jclinitstate[0] != 3) ::jclinit(::E);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_E();
        return this;
    }
    function staticGet_e() {
        if (::E.jclinitstate[0] != 3) {
            ::jclinit(::E);
            if (!("E.e" in ::jstatic)) {
                ::jstatic["E.e"] <- null;
                ::jstatic["E.e"] <- ::E().jinit_E_0();
            }
        }
        return ::jstatic["E.e"];
    }
    function staticSet_e(value) {
        if (::E.jclinitstate[0] != 3) ::jclinit(::E);
        ::jstatic["E.e"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::E, ["e"]);
    }
    

    function newInstance_0() {
        return ::E.staticGet_e();
    }
}


