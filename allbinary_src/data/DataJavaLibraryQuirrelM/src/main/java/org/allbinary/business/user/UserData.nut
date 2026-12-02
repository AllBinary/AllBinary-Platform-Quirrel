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
// package org.allbinary.business.user

::UserData <- class(::JObject) {
    static jclassname = "UserData";
    static jpackage = "org.allbinary.business.user";
    static jinterfaces = " ";

    function initFields_UserData() {
    }
    function staticGet_MAXLEN() {
        if (!("UserData.MAXLEN" in ::jstatic)) {
            ::jstatic["UserData.MAXLEN"] <- 0;
            ::jstatic["UserData.MAXLEN"] <- 250;
        }
        return ::jstatic["UserData.MAXLEN"];
    }
    function staticSet_MAXLEN(value) {
        ::jstatic["UserData.MAXLEN"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("UserData.NAME" in ::jstatic)) {
            ::jstatic["UserData.NAME"] <- null;
            ::jstatic["UserData.NAME"] <- "USER_NAME";
        }
        return ::jstatic["UserData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["UserData.NAME"] <- value;
        return value;
    };
    function staticGet_USERNAME() {
        if (!("UserData.USERNAME" in ::jstatic)) {
            ::jstatic["UserData.USERNAME"] <- null;
            ::jstatic["UserData.USERNAME"] <- "CUSTOMER_USER_NAME";
        }
        return ::jstatic["UserData.USERNAME"];
    }
    function staticSet_USERNAME(value) {
        ::jstatic["UserData.USERNAME"] <- value;
        return value;
    };
    function staticGet_PASSWORD() {
        if (!("UserData.PASSWORD" in ::jstatic)) {
            ::jstatic["UserData.PASSWORD"] <- null;
            ::jstatic["UserData.PASSWORD"] <- "CUSTOMER_PASSWORD";
        }
        return ::jstatic["UserData.PASSWORD"];
    }
    function staticSet_PASSWORD(value) {
        ::jstatic["UserData.PASSWORD"] <- value;
        return value;
    };
    function staticGet_PREFIXNAME() {
        if (!("UserData.PREFIXNAME" in ::jstatic)) {
            ::jstatic["UserData.PREFIXNAME"] <- null;
            ::jstatic["UserData.PREFIXNAME"] <- "CUSTOMER_PREFIX_NAME";
        }
        return ::jstatic["UserData.PREFIXNAME"];
    }
    function staticSet_PREFIXNAME(value) {
        ::jstatic["UserData.PREFIXNAME"] <- value;
        return value;
    };
    function staticGet_FIRSTNAME() {
        if (!("UserData.FIRSTNAME" in ::jstatic)) {
            ::jstatic["UserData.FIRSTNAME"] <- null;
            ::jstatic["UserData.FIRSTNAME"] <- "CUSTOMER_FIRST_NAME";
        }
        return ::jstatic["UserData.FIRSTNAME"];
    }
    function staticSet_FIRSTNAME(value) {
        ::jstatic["UserData.FIRSTNAME"] <- value;
        return value;
    };
    function staticGet_LASTNAME() {
        if (!("UserData.LASTNAME" in ::jstatic)) {
            ::jstatic["UserData.LASTNAME"] <- null;
            ::jstatic["UserData.LASTNAME"] <- "CUSTOMER_LAST_NAME";
        }
        return ::jstatic["UserData.LASTNAME"];
    }
    function staticSet_LASTNAME(value) {
        ::jstatic["UserData.LASTNAME"] <- value;
        return value;
    };
    function staticGet_MIDDLENAME() {
        if (!("UserData.MIDDLENAME" in ::jstatic)) {
            ::jstatic["UserData.MIDDLENAME"] <- null;
            ::jstatic["UserData.MIDDLENAME"] <- "CUSTOMER_MIDDLE_NAME";
        }
        return ::jstatic["UserData.MIDDLENAME"];
    }
    function staticSet_MIDDLENAME(value) {
        ::jstatic["UserData.MIDDLENAME"] <- value;
        return value;
    };
    function staticGet_SUFFIXNAME() {
        if (!("UserData.SUFFIXNAME" in ::jstatic)) {
            ::jstatic["UserData.SUFFIXNAME"] <- null;
            ::jstatic["UserData.SUFFIXNAME"] <- "CUSTOMER_SUFFIX_NAME";
        }
        return ::jstatic["UserData.SUFFIXNAME"];
    }
    function staticSet_SUFFIXNAME(value) {
        ::jstatic["UserData.SUFFIXNAME"] <- value;
        return value;
    };
    function staticGet_COMPANY() {
        if (!("UserData.COMPANY" in ::jstatic)) {
            ::jstatic["UserData.COMPANY"] <- null;
            ::jstatic["UserData.COMPANY"] <- "CUSTOMER_COMPANY";
        }
        return ::jstatic["UserData.COMPANY"];
    }
    function staticSet_COMPANY(value) {
        ::jstatic["UserData.COMPANY"] <- value;
        return value;
    };
    function staticGet_POSITIONATCOMPANY() {
        if (!("UserData.POSITIONATCOMPANY" in ::jstatic)) {
            ::jstatic["UserData.POSITIONATCOMPANY"] <- null;
            ::jstatic["UserData.POSITIONATCOMPANY"] <- "CUSTOMER_POSITION_AT_COMPANY";
        }
        return ::jstatic["UserData.POSITIONATCOMPANY"];
    }
    function staticSet_POSITIONATCOMPANY(value) {
        ::jstatic["UserData.POSITIONATCOMPANY"] <- value;
        return value;
    };
    function staticGet_MAINEMAIL() {
        if (!("UserData.MAINEMAIL" in ::jstatic)) {
            ::jstatic["UserData.MAINEMAIL"] <- null;
            ::jstatic["UserData.MAINEMAIL"] <- "CUSTOMER_MAIN_EMAIL";
        }
        return ::jstatic["UserData.MAINEMAIL"];
    }
    function staticSet_MAINEMAIL(value) {
        ::jstatic["UserData.MAINEMAIL"] <- value;
        return value;
    };
    function staticGet_SECONDARYEMAIL() {
        if (!("UserData.SECONDARYEMAIL" in ::jstatic)) {
            ::jstatic["UserData.SECONDARYEMAIL"] <- null;
            ::jstatic["UserData.SECONDARYEMAIL"] <- "CUSTOMER_SECONDARY_EMAIL";
        }
        return ::jstatic["UserData.SECONDARYEMAIL"];
    }
    function staticSet_SECONDARYEMAIL(value) {
        ::jstatic["UserData.SECONDARYEMAIL"] <- value;
        return value;
    };
    function staticGet_HOMEPHONE() {
        if (!("UserData.HOMEPHONE" in ::jstatic)) {
            ::jstatic["UserData.HOMEPHONE"] <- null;
            ::jstatic["UserData.HOMEPHONE"] <- "CUSTOMER_HOME_PHONE";
        }
        return ::jstatic["UserData.HOMEPHONE"];
    }
    function staticSet_HOMEPHONE(value) {
        ::jstatic["UserData.HOMEPHONE"] <- value;
        return value;
    };
    function staticGet_CELLPHONE() {
        if (!("UserData.CELLPHONE" in ::jstatic)) {
            ::jstatic["UserData.CELLPHONE"] <- null;
            ::jstatic["UserData.CELLPHONE"] <- "CUSTOMER_CELL_PHONE";
        }
        return ::jstatic["UserData.CELLPHONE"];
    }
    function staticSet_CELLPHONE(value) {
        ::jstatic["UserData.CELLPHONE"] <- value;
        return value;
    };
    function staticGet_WORKPHONE() {
        if (!("UserData.WORKPHONE" in ::jstatic)) {
            ::jstatic["UserData.WORKPHONE"] <- null;
            ::jstatic["UserData.WORKPHONE"] <- "CUSTOMER_WORK_PHONE";
        }
        return ::jstatic["UserData.WORKPHONE"];
    }
    function staticSet_WORKPHONE(value) {
        ::jstatic["UserData.WORKPHONE"] <- value;
        return value;
    };
    function staticGet_OTHERCONTACT() {
        if (!("UserData.OTHERCONTACT" in ::jstatic)) {
            ::jstatic["UserData.OTHERCONTACT"] <- null;
            ::jstatic["UserData.OTHERCONTACT"] <- "CUSTOMER_OTHER_CONTACT";
        }
        return ::jstatic["UserData.OTHERCONTACT"];
    }
    function staticSet_OTHERCONTACT(value) {
        ::jstatic["UserData.OTHERCONTACT"] <- value;
        return value;
    };
    function staticGet_ELECTRONICDEVICE() {
        if (!("UserData.ELECTRONICDEVICE" in ::jstatic)) {
            ::jstatic["UserData.ELECTRONICDEVICE"] <- null;
            ::jstatic["UserData.ELECTRONICDEVICE"] <- "CUSTOMER_ELECTRONIC_DEVICE";
        }
        return ::jstatic["UserData.ELECTRONICDEVICE"];
    }
    function staticSet_ELECTRONICDEVICE(value) {
        ::jstatic["UserData.ELECTRONICDEVICE"] <- value;
        return value;
    };
    function staticGet_FAX() {
        if (!("UserData.FAX" in ::jstatic)) {
            ::jstatic["UserData.FAX"] <- null;
            ::jstatic["UserData.FAX"] <- "CUSTOMER_FAX";
        }
        return ::jstatic["UserData.FAX"];
    }
    function staticSet_FAX(value) {
        ::jstatic["UserData.FAX"] <- value;
        return value;
    };
    function staticGet_SECRET() {
        if (!("UserData.SECRET" in ::jstatic)) {
            ::jstatic["UserData.SECRET"] <- null;
            ::jstatic["UserData.SECRET"] <- "CUSTOMER_SECRET";
        }
        return ::jstatic["UserData.SECRET"];
    }
    function staticSet_SECRET(value) {
        ::jstatic["UserData.SECRET"] <- value;
        return value;
    };
    function staticGet_PERMISSIONS() {
        if (!("UserData.PERMISSIONS" in ::jstatic)) {
            ::jstatic["UserData.PERMISSIONS"] <- null;
            ::jstatic["UserData.PERMISSIONS"] <- "CUSTOMER_PERMISSIONS";
        }
        return ::jstatic["UserData.PERMISSIONS"];
    }
    function staticSet_PERMISSIONS(value) {
        ::jstatic["UserData.PERMISSIONS"] <- value;
        return value;
    };
    function staticGet_CONFIGURATION() {
        if (!("UserData.CONFIGURATION" in ::jstatic)) {
            ::jstatic["UserData.CONFIGURATION"] <- null;
            ::jstatic["UserData.CONFIGURATION"] <- "CUSTOMER_CONFIGURATION";
        }
        return ::jstatic["UserData.CONFIGURATION"];
    }
    function staticSet_CONFIGURATION(value) {
        ::jstatic["UserData.CONFIGURATION"] <- value;
        return value;
    };
    

    function jinit_UserData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserData();
        return this;
    }
}


