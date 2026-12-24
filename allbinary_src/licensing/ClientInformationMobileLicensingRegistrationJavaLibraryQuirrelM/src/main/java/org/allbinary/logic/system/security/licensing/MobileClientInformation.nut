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
// package org.allbinary.logic.system.security.licensing

::MobileClientInformation <- class(::AbeClientInformation) {
    static jclassname = "MobileClientInformation";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "MobileClientInformation"];

    function initFields_MobileClientInformation() {
    }
    function staticGet_DESC() {
        if (!("MobileClientInformation.DESC" in ::jstatic)) ::jstatic["MobileClientInformation.DESC"] <- "Mobile";
        return ::jstatic["MobileClientInformation.DESC"];
    }
    function staticSet_DESC(value) {
        if (::MobileClientInformation.jclinitstate[0] != 3) ::jclinit(::MobileClientInformation);
        ::jstatic["MobileClientInformation.DESC"] <- value;
        return value;
    };
    function staticGet_ANDROID_DESC() {
        if (::MobileClientInformation.jclinitstate[0] != 3) {
            ::jclinit(::MobileClientInformation);
            if (!("MobileClientInformation.ANDROID_DESC" in ::jstatic)) {
                ::jstatic["MobileClientInformation.ANDROID_DESC"] <- null;
                ::jstatic["MobileClientInformation.ANDROID_DESC"] <- ("Android" + ::MobileClientInformation.staticGet_DESC());
            }
        }
        return ::jstatic["MobileClientInformation.ANDROID_DESC"];
    }
    function staticSet_ANDROID_DESC(value) {
        if (::MobileClientInformation.jclinitstate[0] != 3) ::jclinit(::MobileClientInformation);
        ::jstatic["MobileClientInformation.ANDROID_DESC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MobileClientInformation, ["DESC", "ANDROID_DESC"]);
    }
    

    function jinit_MobileClientInformation_4(name, version, specialName, shortName) {
        if (::MobileClientInformation.jclinitstate[0] != 3) ::jclinit(::MobileClientInformation);
        ::AbeClientInformation.jinit_AbeClientInformation_4.call(this, name, version, ::jcall(::StringMaker().jinit_StringMaker_0().append_1(specialName).append_1(::CommonSeps.getInstance_0().SPACE).append_1(::PartnerIdentifierFileUtil.getInstance_0().get_0()), "toString_0"), shortName);
        this.initFields_MobileClientInformation();
        local string = this.getSpecialName_0();
        local number = ::jcall(string, "substring_1", ::jint(::jcall(string, "length_0") - 1));
        if ((::Integer.getInteger_1(number) == null)) {
            this.setHardSale_1(false);
        }
        local commonStrings = ::CommonStrings.getInstance_0();
        if (this.isHardSale_0()) {
            this.logUtil.putF_3("Use Hard Coded Selling", this, commonStrings.CONSTRUCTOR);
        } else {
            this.logUtil.putF_3("Don't Use Hard Coded Selling", this, commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function toHashtable_0() {
        local hashtable = ::AbeClientInformation.toHashtable_0.call(this);
        local registrationConfiguration = ::RegistrationConfiguration.getInstance_0();
        hashtable.put_2(registrationConfiguration.NAME, registrationConfiguration.getRegistrationCode_0());
        return hashtable;
    }
}


