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
// package org.allbinary

::AllBinaryAndroidGameInitializationUtil <- class(::JObject) {
    static jclassname = "AllBinaryAndroidGameInitializationUtil";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";

    function initFields_AllBinaryAndroidGameInitializationUtil() {
    }

    function jinit_AllBinaryAndroidGameInitializationUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryAndroidGameInitializationUtil();
        return this;
    }
    

    function init_0() {
        local resourceUtil = ::ResourceUtil.getInstance_0();
        local androidResources = ::AndroidResources.getInstance_0();
        local licenseInitInfoUtil = ::LicenseInitInfoUtil.getInstance_0();
        resourceUtil.addResource_2(licenseInitInfoUtil.INITFILENAME, ::Integer.valueOf_1(androidResources.raw.licenseinitdata));
        resourceUtil.addResource_2(::PartnerIdentifierFileUtil.getInstance_0().FILE_NAME, ::Integer.valueOf_1(androidResources.raw.partner));
        resourceUtil.addResource_2(licenseInitInfoUtil.ABOUT, ::Integer.valueOf_1(androidResources.raw.about));
    }
}


