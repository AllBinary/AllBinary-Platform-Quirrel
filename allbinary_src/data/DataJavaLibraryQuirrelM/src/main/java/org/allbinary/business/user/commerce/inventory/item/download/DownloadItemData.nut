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

::DownloadItemData <- class(::JObject) {
    static jclassname = "DownloadItemData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item.download";
    static jinterfaces = " ";

    function initFields_DownloadItemData() {
    }

    function jinit_DownloadItemData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DownloadItemData();
        return this;
    }
    function staticGet_NAME() {
        if (!("DownloadItemData.NAME" in ::jstatic)) {
            ::jstatic["DownloadItemData.NAME"] <- null;
            ::jstatic["DownloadItemData.NAME"] <- "DOWNLOADITEM_NAME";
        }
        return ::jstatic["DownloadItemData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["DownloadItemData.NAME"] <- value;
        return value;
    };
    function staticGet_ID() {
        if (!("DownloadItemData.ID" in ::jstatic)) {
            ::jstatic["DownloadItemData.ID"] <- null;
            ::jstatic["DownloadItemData.ID"] <- "DOWNLOADITEM_ID";
        }
        return ::jstatic["DownloadItemData.ID"];
    }
    function staticSet_ID(value) {
        ::jstatic["DownloadItemData.ID"] <- value;
        return value;
    };
    function staticGet_SYSTEM() {
        if (!("DownloadItemData.SYSTEM" in ::jstatic)) {
            ::jstatic["DownloadItemData.SYSTEM"] <- null;
            ::jstatic["DownloadItemData.SYSTEM"] <- "DOWNLOADITEM_SYSTEM";
        }
        return ::jstatic["DownloadItemData.SYSTEM"];
    }
    function staticSet_SYSTEM(value) {
        ::jstatic["DownloadItemData.SYSTEM"] <- value;
        return value;
    };
    function staticGet_PLATFORM() {
        if (!("DownloadItemData.PLATFORM" in ::jstatic)) {
            ::jstatic["DownloadItemData.PLATFORM"] <- null;
            ::jstatic["DownloadItemData.PLATFORM"] <- "DOWNLOADITEM_PLATFORM";
        }
        return ::jstatic["DownloadItemData.PLATFORM"];
    }
    function staticSet_PLATFORM(value) {
        ::jstatic["DownloadItemData.PLATFORM"] <- value;
        return value;
    };
    function staticGet_SPECIAL_NAME() {
        if (!("DownloadItemData.SPECIAL_NAME" in ::jstatic)) {
            ::jstatic["DownloadItemData.SPECIAL_NAME"] <- null;
            ::jstatic["DownloadItemData.SPECIAL_NAME"] <- "DOWNLOADITEM_SPECIAL_NAME";
        }
        return ::jstatic["DownloadItemData.SPECIAL_NAME"];
    }
    function staticSet_SPECIAL_NAME(value) {
        ::jstatic["DownloadItemData.SPECIAL_NAME"] <- value;
        return value;
    };
    function staticGet_VERSION() {
        if (!("DownloadItemData.VERSION" in ::jstatic)) {
            ::jstatic["DownloadItemData.VERSION"] <- null;
            ::jstatic["DownloadItemData.VERSION"] <- "DOWNLOADITEM_VERSION";
        }
        return ::jstatic["DownloadItemData.VERSION"];
    }
    function staticSet_VERSION(value) {
        ::jstatic["DownloadItemData.VERSION"] <- value;
        return value;
    };
    function staticGet_CHANGES() {
        if (!("DownloadItemData.CHANGES" in ::jstatic)) {
            ::jstatic["DownloadItemData.CHANGES"] <- null;
            ::jstatic["DownloadItemData.CHANGES"] <- "DOWNLOADITEM_CHANGES";
        }
        return ::jstatic["DownloadItemData.CHANGES"];
    }
    function staticSet_CHANGES(value) {
        ::jstatic["DownloadItemData.CHANGES"] <- value;
        return value;
    };
    function staticGet_LICENSE_FILE() {
        if (!("DownloadItemData.LICENSE_FILE" in ::jstatic)) {
            ::jstatic["DownloadItemData.LICENSE_FILE"] <- null;
            ::jstatic["DownloadItemData.LICENSE_FILE"] <- "DOWNLOADITEM_LICENSE_FILE";
        }
        return ::jstatic["DownloadItemData.LICENSE_FILE"];
    }
    function staticSet_LICENSE_FILE(value) {
        ::jstatic["DownloadItemData.LICENSE_FILE"] <- value;
        return value;
    };
    function staticGet_FILE() {
        if (!("DownloadItemData.FILE" in ::jstatic)) {
            ::jstatic["DownloadItemData.FILE"] <- null;
            ::jstatic["DownloadItemData.FILE"] <- "DOWNLOADITEM_FILE";
        }
        return ::jstatic["DownloadItemData.FILE"];
    }
    function staticSet_FILE(value) {
        ::jstatic["DownloadItemData.FILE"] <- value;
        return value;
    };
    function staticGet_EXTRA_FILES() {
        if (!("DownloadItemData.EXTRA_FILES" in ::jstatic)) {
            ::jstatic["DownloadItemData.EXTRA_FILES"] <- null;
            ::jstatic["DownloadItemData.EXTRA_FILES"] <- "DOWNLOADITEM_EXTRA_FILES";
        }
        return ::jstatic["DownloadItemData.EXTRA_FILES"];
    }
    function staticSet_EXTRA_FILES(value) {
        ::jstatic["DownloadItemData.EXTRA_FILES"] <- value;
        return value;
    };
    function staticGet_SIZE() {
        if (!("DownloadItemData.SIZE" in ::jstatic)) {
            ::jstatic["DownloadItemData.SIZE"] <- null;
            ::jstatic["DownloadItemData.SIZE"] <- "DOWNLOADITEM_SIZE";
        }
        return ::jstatic["DownloadItemData.SIZE"];
    }
    function staticSet_SIZE(value) {
        ::jstatic["DownloadItemData.SIZE"] <- value;
        return value;
    };
    function staticGet_VALID_TIME() {
        if (!("DownloadItemData.VALID_TIME" in ::jstatic)) {
            ::jstatic["DownloadItemData.VALID_TIME"] <- null;
            ::jstatic["DownloadItemData.VALID_TIME"] <- "DOWNLOADITEM_VALID_TIME";
        }
        return ::jstatic["DownloadItemData.VALID_TIME"];
    }
    function staticSet_VALID_TIME(value) {
        ::jstatic["DownloadItemData.VALID_TIME"] <- value;
        return value;
    };
    function staticGet_VALID_TIME_YEARS() {
        if (!("DownloadItemData.VALID_TIME_YEARS" in ::jstatic)) {
            ::jstatic["DownloadItemData.VALID_TIME_YEARS"] <- null;
            ::jstatic["DownloadItemData.VALID_TIME_YEARS"] <- "DOWNLOADITEM_VALID_TIME_YEAR";
        }
        return ::jstatic["DownloadItemData.VALID_TIME_YEARS"];
    }
    function staticSet_VALID_TIME_YEARS(value) {
        ::jstatic["DownloadItemData.VALID_TIME_YEARS"] <- value;
        return value;
    };
    function staticGet_VALID_TIME_MONTHS() {
        if (!("DownloadItemData.VALID_TIME_MONTHS" in ::jstatic)) {
            ::jstatic["DownloadItemData.VALID_TIME_MONTHS"] <- null;
            ::jstatic["DownloadItemData.VALID_TIME_MONTHS"] <- "DOWNLOADITEM_VALID_TIME_MONTH";
        }
        return ::jstatic["DownloadItemData.VALID_TIME_MONTHS"];
    }
    function staticSet_VALID_TIME_MONTHS(value) {
        ::jstatic["DownloadItemData.VALID_TIME_MONTHS"] <- value;
        return value;
    };
    function staticGet_VALID_TIME_DAYS() {
        if (!("DownloadItemData.VALID_TIME_DAYS" in ::jstatic)) {
            ::jstatic["DownloadItemData.VALID_TIME_DAYS"] <- null;
            ::jstatic["DownloadItemData.VALID_TIME_DAYS"] <- "DOWNLOADITEM_VALID_TIME_DAY";
        }
        return ::jstatic["DownloadItemData.VALID_TIME_DAYS"];
    }
    function staticSet_VALID_TIME_DAYS(value) {
        ::jstatic["DownloadItemData.VALID_TIME_DAYS"] <- value;
        return value;
    };
    function staticGet_VALID_TIME_HOURS() {
        if (!("DownloadItemData.VALID_TIME_HOURS" in ::jstatic)) {
            ::jstatic["DownloadItemData.VALID_TIME_HOURS"] <- null;
            ::jstatic["DownloadItemData.VALID_TIME_HOURS"] <- "DOWNLOADITEM_VALID_TIME_HOUR";
        }
        return ::jstatic["DownloadItemData.VALID_TIME_HOURS"];
    }
    function staticSet_VALID_TIME_HOURS(value) {
        ::jstatic["DownloadItemData.VALID_TIME_HOURS"] <- value;
        return value;
    };
    function staticGet_VALID_TIME_MINUTES() {
        if (!("DownloadItemData.VALID_TIME_MINUTES" in ::jstatic)) {
            ::jstatic["DownloadItemData.VALID_TIME_MINUTES"] <- null;
            ::jstatic["DownloadItemData.VALID_TIME_MINUTES"] <- "DOWNLOADITEM_VALID_TIME_MINUTES";
        }
        return ::jstatic["DownloadItemData.VALID_TIME_MINUTES"];
    }
    function staticSet_VALID_TIME_MINUTES(value) {
        ::jstatic["DownloadItemData.VALID_TIME_MINUTES"] <- value;
        return value;
    };
    function staticGet_VALID_TIME_SECONDS() {
        if (!("DownloadItemData.VALID_TIME_SECONDS" in ::jstatic)) {
            ::jstatic["DownloadItemData.VALID_TIME_SECONDS"] <- null;
            ::jstatic["DownloadItemData.VALID_TIME_SECONDS"] <- "DOWNLOADITEM_VALID_TIME_SECONDS";
        }
        return ::jstatic["DownloadItemData.VALID_TIME_SECONDS"];
    }
    function staticSet_VALID_TIME_SECONDS(value) {
        ::jstatic["DownloadItemData.VALID_TIME_SECONDS"] <- value;
        return value;
    };
    function staticGet_RETRIES() {
        if (!("DownloadItemData.RETRIES" in ::jstatic)) {
            ::jstatic["DownloadItemData.RETRIES"] <- null;
            ::jstatic["DownloadItemData.RETRIES"] <- "DOWNLOADITEM_RETRIES";
        }
        return ::jstatic["DownloadItemData.RETRIES"];
    }
    function staticSet_RETRIES(value) {
        ::jstatic["DownloadItemData.RETRIES"] <- value;
        return value;
    };
}


