// Generated Code Do Not Modify
// package org.bouncycastle.jce.provider

::BouncyCastleProvider <- class(::Provider) {
    static jclassname = "BouncyCastleProvider";
    static jpackage = "org.bouncycastle.jce.provider";
    static jinterfaces = " ";

    function initFields_BouncyCastleProvider() {
    }
    function staticGet_info() {
        if (!("BouncyCastleProvider.info" in ::jstatic)) {
            ::jstatic["BouncyCastleProvider.info"] <- null;
            ::jstatic["BouncyCastleProvider.info"] <- "BouncyCastle Security Provider v1.41";
        }
        return ::jstatic["BouncyCastleProvider.info"];
    }
    function staticSet_info(value) {
        ::jstatic["BouncyCastleProvider.info"] <- value;
        return value;
    };
    function staticGet_PROVIDER_NAME() {
        if (!("BouncyCastleProvider.PROVIDER_NAME" in ::jstatic)) {
            ::jstatic["BouncyCastleProvider.PROVIDER_NAME"] <- null;
            ::jstatic["BouncyCastleProvider.PROVIDER_NAME"] <- "BC";
        }
        return ::jstatic["BouncyCastleProvider.PROVIDER_NAME"];
    }
    function staticSet_PROVIDER_NAME(value) {
        ::jstatic["BouncyCastleProvider.PROVIDER_NAME"] <- value;
        return value;
    };
    

    function jinit_BouncyCastleProvider_0() {
        ::Provider.jinit_Provider_3.call(this, ::BouncyCastleProvider.staticGet_PROVIDER_NAME(), 1.41, ::BouncyCastleProvider.staticGet_info());
        this.initFields_BouncyCastleProvider();
        return this;
    }
    

    function setParameter_2(parameterName, parameter) {
    }
}


