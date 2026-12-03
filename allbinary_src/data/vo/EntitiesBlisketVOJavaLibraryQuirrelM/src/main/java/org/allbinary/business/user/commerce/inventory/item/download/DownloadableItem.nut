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
// package org.allbinary.business.user.commerce.inventory.item.download

::DownloadableItem <- class(::JObject) {
    static jclassname = "DownloadableItem";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item.download";
    static jinterfaces = " ";
    id = null;
    basicItemId = null;
    enabled = null;
    system = null;
    platform = null;
    specialName = null;
    version = null;
    changes = null;
    licenseFile = null;
    file = null;
    size = null;
    validTime = null;
    retries = null;

    function initFields_DownloadableItem() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    // jquirrel overload: String
    function jinit_DownloadableItem_1_jo1(id) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DownloadableItem();
        local EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.id = ::ProductIdGenerator().jinit_ProductIdGenerator_0().getNext_0();
        this.basicItemId = id;
        this.enabled = ::EntryData.getInstance_0().YES;
        this.system = "Java";
        this.platform = "Android";
        this.specialName = EMPTY_STRING;
        this.version = EMPTY_STRING;
        this.changes = EMPTY_STRING;
        this.licenseFile = EMPTY_STRING;
        this.file = EMPTY_STRING;
        this.size = ::Long.valueOf_1(0);
        this.validTime = ::Long.valueOf_1(0);
        this.retries = EMPTY_STRING;
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_DownloadableItem_1_jo2(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DownloadableItem();
        this.id = hashMap.get_1(::DownloadItemData.staticGet_ID());
        this.basicItemId = hashMap.get_1(::BasicItemData.getInstance_0().ID);
        this.enabled = hashMap.get_1(::EntryData.getInstance_0().ENABLE);
        this.system = hashMap.get_1(::DownloadItemData.staticGet_SYSTEM());
        this.platform = hashMap.get_1(::DownloadItemData.staticGet_PLATFORM());
        this.specialName = hashMap.get_1(::DownloadItemData.staticGet_SPECIAL_NAME());
        this.version = hashMap.get_1(::DownloadItemData.staticGet_VERSION());
        this.changes = hashMap.get_1(::DownloadItemData.staticGet_CHANGES());
        this.licenseFile = hashMap.get_1(::DownloadItemData.staticGet_LICENSE_FILE());
        this.file = hashMap.get_1(::DownloadItemData.staticGet_FILE());
        local value = hashMap.get_1(::DownloadItemData.staticGet_SIZE());
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", value)) {
            this.size = ::Long.valueOf_1(value);
        } else {
            this.size = 0;
        }
        local validTime = hashMap.get_1(::DownloadItemData.staticGet_VALID_TIME());
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", validTime)) {
            this.validTime = ::Long.valueOf_1(validTime);
        } else {
            local totalYears = hashMap.get_1(::DownloadItemData.staticGet_VALID_TIME_YEARS());
            local totalMonths = hashMap.get_1(::DownloadItemData.staticGet_VALID_TIME_MONTHS());
            local totalDays = hashMap.get_1(::DownloadItemData.staticGet_VALID_TIME_DAYS());
            local totalHours = hashMap.get_1(::DownloadItemData.staticGet_VALID_TIME_HOURS());
            local totalMinutes = hashMap.get_1(::DownloadItemData.staticGet_VALID_TIME_MINUTES());
            local totalSeconds = hashMap.get_1(::DownloadItemData.staticGet_VALID_TIME_SECONDS());
            local totalTime = ::TimeUtil.getInstance_0().getTotalTime_6(totalYears, totalMonths, totalDays, totalHours, totalMinutes, totalSeconds);
            this.validTime = totalTime;
        }
        this.retries = hashMap.get_1(::DownloadItemData.staticGet_RETRIES());
        return this;
    }

    // Quirrel: Java overloads of jinit_DownloadableItem_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_DownloadableItem_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.jinit_DownloadableItem_1_jo1(jarg0);
        return this.jinit_DownloadableItem_1_jo2(jarg0);
    }
    

    function toVector_0() {
        local calendar = ::Calendar.getInstance_0();
        local time = ::jcall(calendar.getTimeInMillis_0(), "toString_0");
        local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
        values.add_1(this.getId_0());
        values.add_1(this.basicItemId);
        values.add_1(this.enabled);
        values.add_1(this.getSpecialName_0());
        values.add_1(this.getVersion_0());
        values.add_1(this.getChanges_0());
        values.add_1(this.getSystem_0());
        values.add_1(this.getPlatform_0());
        values.add_1(this.getLicenseFile_0());
        values.add_1(this.getFile_0());
        values.add_1(::jcall(this.getSize_0(), "toString_0"));
        values.add_1(::jcall(this.getValidTime_0(), "toString_0"));
        values.add_1(this.getRetries_0());
        values.add_1(time);
        values.add_1(time);
        return values;
    }
    

    function toHashMap_0() {
        local values = ::StdUtil.getInstance_0().createHashMap_0();
        values.put_2(::DownloadItemData.staticGet_ID(), this.getId_0());
        values.put_2(::BasicItemData.getInstance_0().ID, this.basicItemId);
        values.put_2(::EntryData.getInstance_0().ENABLE, this.enabled);
        values.put_2(::DownloadItemData.staticGet_SYSTEM(), this.getSystem_0());
        values.put_2(::DownloadItemData.staticGet_PLATFORM(), this.getPlatform_0());
        values.put_2(::DownloadItemData.staticGet_SPECIAL_NAME(), this.getSpecialName_0());
        values.put_2(::DownloadItemData.staticGet_VERSION(), this.getVersion_0());
        values.put_2(::DownloadItemData.staticGet_CHANGES(), this.getChanges_0());
        values.put_2(::DownloadItemData.staticGet_LICENSE_FILE(), this.getLicenseFile_0());
        values.put_2(::DownloadItemData.staticGet_FILE(), this.getFile_0());
        values.put_2(::DownloadItemData.staticGet_SIZE(), ::jcall(this.getSize_0(), "toString_0"));
        values.put_2(::DownloadItemData.staticGet_VALID_TIME(), ::jcall(this.getValidTime_0(), "toString_0"));
        values.put_2(::DownloadItemData.staticGet_RETRIES(), this.getRetries_0());
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        values.put_2(::EntryData.getInstance_0().LASTMODIFIED, time);
        return values;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function getSystem_0() {
        return this.system;
    }
    

    function getPlatform_0() {
        return this.platform;
    }
    

    function getSpecialName_0() {
        return this.specialName;
    }
    

    function getVersion_0() {
        return this.version;
    }
    

    function getChanges_0() {
        return this.changes;
    }
    

    function getLicenseFile_0() {
        return this.licenseFile;
    }
    

    function getFile_0() {
        return this.file;
    }
    

    function getSize_0() {
        return this.size;
    }
    

    function getValidTime_0() {
        return this.validTime;
    }
    

    function getRetries_0() {
        return this.retries;
    }
}


