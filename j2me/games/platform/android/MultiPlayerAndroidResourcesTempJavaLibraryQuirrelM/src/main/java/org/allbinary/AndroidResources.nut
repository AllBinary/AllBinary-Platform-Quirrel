// Generated Code Do Not Modify
// package org.allbinary

::AndroidResources <- class(::JObject) {
    static jclassname = "AndroidResources";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidResources"];
    drawable = null;
    id = null;
    layout = null;
    raw = null;
    string = null;

    function initFields_AndroidResources() {
        this.drawable = ::R_drawable().jinit_R_drawable_0();
        this.id = ::R_id().jinit_R_id_0();
        this.layout = ::R_layout().jinit_R_layout_0();
        this.raw = ::R_raw().jinit_R_raw_0();
        this.string = ::R_string().jinit_R_string_0();
    }

    function jinit_AndroidResources_0() {
        if (::AndroidResources.jclinitstate[0] != 3) ::jclinit(::AndroidResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidResources();
        return this;
    }
    function staticGet_instance() {
        if (::AndroidResources.jclinitstate[0] != 3) {
            ::jclinit(::AndroidResources);
            if (!("AndroidResources.instance" in ::jstatic)) {
                ::jstatic["AndroidResources.instance"] <- null;
                ::jstatic["AndroidResources.instance"] <- ::AndroidResources().jinit_AndroidResources_0();
            }
        }
        return ::jstatic["AndroidResources.instance"];
    }
    function staticSet_instance(value) {
        if (::AndroidResources.jclinitstate[0] != 3) ::jclinit(::AndroidResources);
        ::jstatic["AndroidResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AndroidResources.staticGet_instance();
    }
}


