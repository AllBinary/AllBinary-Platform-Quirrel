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
// package org.allbinary.bundle.logic.system.loader

::CryptService <- class(::JObject) {
    static jclassname = "CryptService";
    static jpackage = "org.allbinary.bundle.logic.system.loader";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    abCryptUtil = null;

    function initFields_CryptService() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.abCryptUtil = ::AbCryptUtil.getInstance_0();
    }
    

    function jinit_CryptService_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CryptService();
        ::Globals.getInstance_0().init_2(::jcall(::jgetclass(this), "getClassLoader_0"), "./");
        this.logUtil.putF_3(("Set Globals: " + ::URLGLOBALS.getWebappPath_0()), this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function getDecryptedInputStream_3(abeClientInformation, name, inputStream) {
        try {
            local key = ::AbKeys.getInstance_0().getKey_2(abeClientInformation, name);
            local decrypted = this.abCryptUtil.decrypt_2(inputStream, key);
            return ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(decrypted);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            this.showLicenseDialog_2(abeClientInformation, e);
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.showLicenseDialog_2(abeClientInformation, e);
            } else {
                throw jcaught0;
            }
        }
        return null;
    }
    

    function showLicenseDialog_2(abeClientInformation, e) {
        try {
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            local basicTextJDialog = ::BasicTextJDialog().jinit_BasicTextJDialog_1(e.getMessage_0());
            try {
                local abeLicenseInterface = ::AbeLicenseInterfaceFactory.getInstance_0().getLicenseInstance_1(abeClientInformation);
                if ((abeLicenseInterface != ::AbeNoLicense.getInstance_0())) {
                    if (abeLicenseInterface.isValid_0()) {
                        basicTextJDialog.setText_1("Subscription Invalid");
                    }
                }
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "LicensingException")) {
                    local e2 = jcaught2;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e2);
                } else {
                    throw jcaught2;
                }
            }
            basicTextJDialog.addCloseListener_1(::ExitCloseListener().jinit_ExitCloseListener_0());
            basicTextJDialog.setVisible_1(true);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e3 = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e3);
            } else {
                throw jcaught1;
            }
        }
    }
}


