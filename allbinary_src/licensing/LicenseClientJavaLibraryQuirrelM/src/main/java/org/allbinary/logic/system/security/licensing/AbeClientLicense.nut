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

::AbeClientLicense <- class(::JObject) {
    static jclassname = "AbeClientLicense";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " AbeLicenseInterface ";
    hashtable = null;
    id = null;
    servers = null;
    special = null;
    licenseType = null;

    function initFields_AbeClientLicense() {
        ;
        ;
        ;
        this.special = null;
        ;
    }
    

    function jinit_AbeClientLicense_1(hashtable) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbeClientLicense();
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        local abeClientInformationData = ::AbeClientInformationData.getInstance_0();
        local keyValue = hashtable.get_1(abeClientInformationData.KEY);
        if ((keyValue != null)) {
            if (::jinstanceof(keyValue, "String")) {
                this.hashtable.put_2(abeClientInformationData.KEY, keyValue);
            }
        }
        this.id = hashtable.get_1(abeClientInformationData.LICENSEID);
        local vector = hashtable.get_1(abeClientInformationData.LICENSESERVERS);
        this.servers = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            this.servers.add_1(vector.get_1(index));
        }
        local stringUtil = ::StringUtil.getInstance_0();
        this.setSpecial_1(stringUtil.getNonNull_1(hashtable.get_1(abeClientInformationData.SPECIAL)));
        local licenseTypeString = stringUtil.getNonNull_1(hashtable.get_1(abeClientInformationData.LICENSE_TYPE));
        this.licenseType = ::LicenseTypeFactory.getInstance_0().getInstance_1(licenseTypeString);
        return this;
    }
    

    function hasRequiredKeys_1(resultHashtable) {
        local abeClientInformationData = ::AbeClientInformationData.getInstance_0();
        if ((((resultHashtable.containsKey_1(abeClientInformationData.LICENSEID) && resultHashtable.containsKey_1(abeClientInformationData.LICENSESERVERS)) && resultHashtable.containsKey_1(abeClientInformationData.KEY)) && resultHashtable.containsKey_1(abeClientInformationData.LICENSE_TYPE))) {
            return true;
        } else {
            return false;
        }
    }
    

    function hasKey_0() {
        return this.isValid_0();
    }
    

    function getKey_1(keyName) {
        return this.hashtable.get_1(keyName);
    }
    

    function getLicenseId_0() {
        return this.id;
    }
    

    function getServers_0() {
        return this.servers;
    }
    

    function isValid_0() {
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (!::jcall(stringValidationUtil, "isEmpty_1", this.getKey_1(::AbeClientInformationData.getInstance_0().KEY))) {
            return true;
        }
        return false;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local BREAK = "<br/>";
        stringBuffer.append_1("License Id: ");
        stringBuffer.append_1(this.getLicenseId_0());
        stringBuffer.append_1(BREAK);
        stringBuffer.append_1("Is Valid: ");
        stringBuffer.appendboolean_1(this.isValid_0());
        stringBuffer.append_1(BREAK);
        stringBuffer.append_1("Keys: ");
        stringBuffer.append_1(::jcall(this.hashtable, "toString_0"));
        stringBuffer.append_1(BREAK);
        local serverVector = this.getServers_0();
        local size = serverVector.size_0();
        for (local index = 0; (index < size); index++) {
            local nextServerString = serverVector.get_1(index);
            stringBuffer.append_1("Server: ");
            stringBuffer.append_1(nextServerString);
            stringBuffer.append_1(BREAK);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function setSpecial_1(special) {
        this.special = special;
    }
    

    function getSpecial_0() {
        return this.special;
    }
    

    function getLicenseType_0() {
        return this.licenseType;
    }
}


