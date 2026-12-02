// Generated Code Do Not Modify
// package org.allbinary

::AndroidResources <- class(::JObject) {
    static jclassname = "AndroidResources";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";
    drawable = null;
    id = null;
    layout = null;
    raw = null;
    string = null;

    function initFields_AndroidResources() {
        this.drawable = ::drawable().jinit_drawable_0();
        this.id = ::id().jinit_id_0();
        this.layout = ::layout().jinit_layout_0();
        this.raw = ::raw().jinit_raw_0();
        this.string = ::string().jinit_string_0();
    }

    function jinit_AndroidResources_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidResources();
        return this;
    }
    function staticGet_instance() {
        if (!("AndroidResources.instance" in ::jstatic)) {
            ::jstatic["AndroidResources.instance"] <- null;
            ::jstatic["AndroidResources.instance"] <- ::AndroidResources().jinit_AndroidResources_0();
        }
        return ::jstatic["AndroidResources.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AndroidResources.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AndroidResources.staticGet_instance();
    }
}


