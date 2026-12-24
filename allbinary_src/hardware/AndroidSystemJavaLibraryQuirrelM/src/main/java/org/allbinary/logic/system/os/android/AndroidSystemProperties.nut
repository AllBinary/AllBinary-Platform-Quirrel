/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.android

::AndroidSystemProperties <- class(::JObject) {
    static jclassname = "AndroidSystemProperties";
    static jpackage = "org.allbinary.logic.system.os.android";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidSystemProperties"];
    commonStrings = null;

    function initFields_AndroidSystemProperties() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    function staticGet_SINGLETON() {
        if (::AndroidSystemProperties.jclinitstate[0] != 3) {
            ::jclinit(::AndroidSystemProperties);
            if (!("AndroidSystemProperties.SINGLETON" in ::jstatic)) {
                ::jstatic["AndroidSystemProperties.SINGLETON"] <- null;
                ::jstatic["AndroidSystemProperties.SINGLETON"] <- ::AndroidSystemProperties().jinit_AndroidSystemProperties_1(::ResourceUtil.getInstance_0().getContext_0());
            }
        }
        return ::jstatic["AndroidSystemProperties.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::AndroidSystemProperties.jclinitstate[0] != 3) ::jclinit(::AndroidSystemProperties);
        ::jstatic["AndroidSystemProperties.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidSystemProperties, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::AndroidSystemProperties.staticGet_SINGLETON();
    }
    

    function jinit_AndroidSystemProperties_1(context) {
        if (::AndroidSystemProperties.jclinitstate[0] != 3) ::jclinit(::AndroidSystemProperties);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidSystemProperties();
        return this;
    }
    

    function getDeviceId_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function getDeviceSoftwareVersion_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getLine1Number_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getNetworkCountryIso_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getNetworkOperator_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getNetworkOperatorName_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getSimCountryIso_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getSimOperator_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getSimOperatorName_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getSimSerialNumber_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getSubscriberId_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getVoiceMailAlphaTag_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getVoiceMailNumber_0() {
        return this.commonStrings.DISABLE;
    }
    

    function getNetworkType_0() {
        return ::jint(-1);
    }
    

    function getPhoneType_0() {
        return ::jint(-1);
    }
    

    function getBoard_0() {
        return ::Build.staticGet_BOARD();
    }
    

    function getBrand_0() {
        return ::Build.staticGet_BRAND();
    }
    

    function getDevice_0() {
        return ::Build.staticGet_DEVICE();
    }
    

    function getFingerprint_0() {
        return ::Build.staticGet_FINGERPRINT();
    }
    

    function getHost_0() {
        return ::Build.staticGet_HOST();
    }
    

    function getId_0() {
        return ::Build.staticGet_ID();
    }
    

    function getModel_0() {
        return ::Build.staticGet_MODEL();
    }
    

    function getProduct_0() {
        return ::Build.staticGet_PRODUCT();
    }
    

    function getTags_0() {
        return ::Build.staticGet_TAGS();
    }
    

    function getTime_0() {
        return ::Build.staticGet_TIME();
    }
    

    function getType_0() {
        return ::Build.staticGet_TYPE();
    }
    

    function getUser_0() {
        return ::Build.staticGet_USER();
    }
}


