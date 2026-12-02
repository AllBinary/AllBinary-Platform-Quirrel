// Generated Code Do Not Modify
// package org.osgi.framework

::Constants <- class(::JObject) {
    static jclassname = "Constants";
    static jpackage = "org.osgi.framework";
    static jinterfaces = " ";

    function jinit_Constants_0() {
        ::JObject.jinit_JObject_0.call(this);
        return this;
    }
    function staticGet_BUNDLE_SYMBOLICNAME() {
        if (!("Constants.BUNDLE_SYMBOLICNAME" in ::jstatic)) {
            ::jstatic["Constants.BUNDLE_SYMBOLICNAME"] <- null;
            ::jstatic["Constants.BUNDLE_SYMBOLICNAME"] <- ::StringUtil.getInstance_0().EMPTY_STRING;
        }
        return ::jstatic["Constants.BUNDLE_SYMBOLICNAME"];
    }
    function staticSet_BUNDLE_SYMBOLICNAME(value) {
        ::jstatic["Constants.BUNDLE_SYMBOLICNAME"] <- value;
        return value;
    };
}


