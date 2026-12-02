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
// package org.allbinary.logic.system.security.licensing.registration

::LicenseRegistrationUtil <- class(::JObject) {
    static jclassname = "LicenseRegistrationUtil";
    static jpackage = "org.allbinary.logic.system.security.licensing.registration";
    static jinterfaces = " ";

    function initFields_LicenseRegistrationUtil() {
    }
    

    function jinit_LicenseRegistrationUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseRegistrationUtil();
        return this;
    }
    

    function process_2(abeClientInformation, registrationId) {
        try {
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.put_3((::CommonLabels.getInstance_0().START_LABEL + "License Registration"), "LicenseRegistrationUtil", commonStrings.PROCESS);
            local registrationConfiguration = ::RegistrationConfiguration.getInstance_0();
            registrationConfiguration.setRegistrationCode_1(registrationId);
            registrationConfiguration.write_0();
            local hashtable = abeClientInformation.toHashtable_0();
            hashtable.put_2(::RegistrationConfiguration.getInstance_0().NAME, registrationId);
            hashtable.put_2("message", ::SpecialMessageUtil.getInstance_0().get_0());
            ::XmlRpcRemoteLicenseRegistrationClient().jinit_XmlRpcRemoteLicenseRegistrationClient_1(abeClientInformation).get_1(hashtable);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putOE_4("License Registration Exception", "LicenseRegistrationUtil", "License Registration", e);
            } else {
                throw jcaught0;
            }
        }
    }
}


