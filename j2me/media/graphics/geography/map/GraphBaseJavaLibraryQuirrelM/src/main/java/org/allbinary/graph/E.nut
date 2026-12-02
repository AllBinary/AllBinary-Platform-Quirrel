// Generated Code Do Not Modify
// package org.allbinary.graph

::E <- class(::JObject) {
    static jclassname = "E";
    static jpackage = "org.allbinary.graph";
    static jinterfaces = " ";

    function initFields_E() {
    }

    function jinit_E_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_E();
        return this;
    }
    function staticGet_e() {
        if (!("E.e" in ::jstatic)) {
            ::jstatic["E.e"] <- null;
            ::jstatic["E.e"] <- ::E().jinit_E_0();
        }
        return ::jstatic["E.e"];
    }
    function staticSet_e(value) {
        ::jstatic["E.e"] <- value;
        return value;
    };
    

    function newInstance_0() {
        return ::E.staticGet_e();
    }
}


