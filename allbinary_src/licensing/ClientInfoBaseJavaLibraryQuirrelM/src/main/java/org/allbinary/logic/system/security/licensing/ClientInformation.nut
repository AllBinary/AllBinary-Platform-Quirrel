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

// This is the information sent to the license server
::ClientInformation <- class(::JObject) {
    static jclassname = "ClientInformation";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " AbeClientInformationInterface ";
    operatingSystemInterface = null;
    tsUtil = null;
    name = null;
    shortName = null;
    version = null;
    specialName = null;
    hardSale = false;
    licenseId = null;
    licenseServers = null;

    function initFields_ClientInformation() {
        this.operatingSystemInterface = ::NoOperatingSystem.staticGet_NO_OPERATING_SYSTEM();
        this.tsUtil = ::TsUtil.getInstance_0();
        ;
        ;
        ;
        ;
        this.hardSale = true;
        this.licenseId = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.licenseServers = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
    }
    

    function jinit_ClientInformation_4(name, version, specialName, shortName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ClientInformation();
        this.name = name;
        this.version = version;
        this.specialName = specialName;
        this.shortName = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(shortName).append_1(::CommonSeps.getInstance_0().UNDERSCORE).append_1(version), "toString_0");
        this.init_0();
        return this;
    }
    

    function init_0() {
    }
    

    function getOperatingSystemInterface_0() {
        return this.operatingSystemInterface;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getSpecialName_0() {
        return this.specialName;
    }
    

    function getVersion_0() {
        return this.version;
    }
    

    function getLicenseId_0() {
        return this.licenseId;
    }
    

    function getLicenseServers_0() {
        return this.licenseServers;
    }
    

    function getLicenseServer_1(index) {
        return this.licenseServers.objectArray[index];
    }
    

    function getNumberOfLicenseServers_0() {
        return this.licenseServers.size_0();
    }
    

    function toHashtable_0() {
        local abeClientInformationData = ::AbeClientInformationData.getInstance_0();
        local genericOperatingSystem = this.getOperatingSystemInterface_0();
        local clientInfoHashtable = ::StdUtil.getInstance_0().createHashtable_0();
        clientInfoHashtable.put_2(abeClientInformationData.NAME, this.name);
        clientInfoHashtable.put_2(abeClientInformationData.VERSION, this.version);
        clientInfoHashtable.put_2(abeClientInformationData.SPECIALNAME, this.specialName);
        clientInfoHashtable.put_2(abeClientInformationData.LICENSEID, this.getLicenseId_0());
        clientInfoHashtable.put_2(abeClientInformationData.OSNAME, ::jcall(genericOperatingSystem, "getName_0"));
        clientInfoHashtable.put_2(abeClientInformationData.OSARCH, genericOperatingSystem.getArch_0());
        clientInfoHashtable.put_2(abeClientInformationData.OSVERSION, genericOperatingSystem.getVersion_0());
        clientInfoHashtable.put_2(abeClientInformationData.OS, ::jcall(genericOperatingSystem, "toString_0"));
        local hardwareInterface = ::SystemHardwareFactory.getInstance_0().getInstance_1(genericOperatingSystem);
        local hardwareString = ::jcall(hardwareInterface, "toString_0");
        clientInfoHashtable.put_2(abeClientInformationData.HARDWARE, hardwareString);
        return clientInfoHashtable;
    }
    

    function isSameId_1(alicenseId) {
        if ((::jcall(this.tsUtil, "compareTo_2", this.getLicenseId_0(), alicenseId) == 0)) {
            return true;
        } else {
            return false;
        }
    }
    

    function isLargerOrDifferentServerList_1(list) {
        local size = ::jint(list.size_0() - 1);
        local currentSize = ::jint(this.licenseServers.size_0() - 1);
        if ((size > currentSize)) {
            return true;
        }
        for (local index = size; (index >= 0); index--) {
            local newServerName = list.objectArray[index];
            for (local index2 = currentSize; (index2 >= 0); index2--) {
                local nextOldServerName = this.licenseServers.objectArray[index];
                if ((::jcall(this.tsUtil, "compareTo_2", newServerName, nextOldServerName) != 0)) {
                    return true;
                }
            }
        }
        return false;
    }
    

    function setHardSale_1(hardSale) {
        this.hardSale = hardSale;
    }
    

    function isHardSale_0() {
        return this.hardSale;
    }
    

    function setOperatingSystemInterface_1(operatingSystemInterface) {
        this.operatingSystemInterface = operatingSystemInterface;
    }
    

    function setLicenseId_1(licenseId) {
        this.licenseId = licenseId;
    }
    

    function setLicenseServers_1(licenseServers) {
        this.licenseServers = licenseServers;
    }
    

    function toShortString_0() {
        return this.shortName;
    }
}


