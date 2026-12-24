// Generated Code Do Not Modify
// package org.allbinary.game.input

::AndroidAPI1KeyFactory <- class(::AndroidKeyFactory) {
    static jclassname = "AndroidAPI1KeyFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidAPI1KeyFactory"];

    function initFields_AndroidAPI1KeyFactory() {
    }
    function staticGet_instance() {
        if (::AndroidAPI1KeyFactory.jclinitstate[0] != 3) {
            ::jclinit(::AndroidAPI1KeyFactory);
            if (!("AndroidAPI1KeyFactory.instance" in ::jstatic)) {
                ::jstatic["AndroidAPI1KeyFactory.instance"] <- null;
                ::jstatic["AndroidAPI1KeyFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["AndroidAPI1KeyFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AndroidAPI1KeyFactory.jclinitstate[0] != 3) ::jclinit(::AndroidAPI1KeyFactory);
        ::jstatic["AndroidAPI1KeyFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidAPI1KeyFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::AndroidAPI1KeyFactory.jclinitstate[0] != 3) ::jclinit(::AndroidAPI1KeyFactory);
        if ((::AndroidAPI1KeyFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::AndroidAPI1KeyFactory.staticSet_instance(::AndroidAPI1KeyFactory().jinit_AndroidAPI1KeyFactory_0());
        }
        return ::AndroidAPI1KeyFactory.staticGet_instance();
    }
    

    function jinit_AndroidAPI1KeyFactory_0() {
        if (::AndroidAPI1KeyFactory.jclinitstate[0] != 3) ::jclinit(::AndroidAPI1KeyFactory);
        ::AndroidKeyFactory.jinit_AndroidKeyFactory_0.call(this);
        this.initFields_AndroidAPI1KeyFactory();
        return this;
    }
}


