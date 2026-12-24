// Generated Code Do Not Modify
// package org.platform

::OpenGLResources <- class(::JObject) {
    static jclassname = "OpenGLResources";
    static jpackage = "org.platform";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLResources"];

    function initFields_OpenGLResources() {
    }

    function jinit_OpenGLResources_0() {
        if (::OpenGLResources.jclinitstate[0] != 3) ::jclinit(::OpenGLResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLResources();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLResources.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLResources);
            if (!("OpenGLResources.instance" in ::jstatic)) {
                ::jstatic["OpenGLResources.instance"] <- null;
                ::jstatic["OpenGLResources.instance"] <- ::OpenGLResources().jinit_OpenGLResources_0();
            }
        }
        return ::jstatic["OpenGLResources.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLResources.jclinitstate[0] != 3) ::jclinit(::OpenGLResources);
        ::jstatic["OpenGLResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLResources.staticGet_instance();
    }
    

    function init_0() {
    }
    

    function isExcluded_1(name) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getIdentifier_3(name, defType, defPackage) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function openRawResource_1(id) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function openRawResourceFromName_1(resourceName) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getResourceAsStream_1(resourceName) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getPackageName_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


