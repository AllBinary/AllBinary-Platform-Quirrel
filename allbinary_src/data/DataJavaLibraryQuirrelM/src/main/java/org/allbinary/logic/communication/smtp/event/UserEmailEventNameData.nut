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
// package org.allbinary.logic.communication.smtp.event

::UserEmailEventNameData <- class(::JObject) {
    static jclassname = "UserEmailEventNameData";
    static jpackage = "org.allbinary.logic.communication.smtp.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "UserEmailEventNameData"];
    eventNameId = 0;
    eventHandlerName = null;

    function initFields_UserEmailEventNameData() {
        ;
        ;
    }
    function staticGet_userNameEvenNameHashMap() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.userNameEvenNameHashMap" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.userNameEvenNameHashMap"] <- null;
                ::jstatic["UserEmailEventNameData.userNameEvenNameHashMap"] <- ::StdUtil.getInstance_0().createHashMap_0();
            }
        }
        return ::jstatic["UserEmailEventNameData.userNameEvenNameHashMap"];
    }
    function staticSet_userNameEvenNameHashMap(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.userNameEvenNameHashMap"] <- value;
        return value;
    };
    function staticGet_nextId() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.nextId" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.nextId"] <- 0;
                ::jstatic["UserEmailEventNameData.nextId"] <- 0;
            }
        }
        return ::jstatic["UserEmailEventNameData.nextId"];
    }
    function staticSet_nextId(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.nextId"] <- value;
        return value;
    };
    function staticGet_INSTALLER() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.INSTALLER" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.INSTALLER"] <- null;
                ::jstatic["UserEmailEventNameData.INSTALLER"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Installer");
            }
        }
        return ::jstatic["UserEmailEventNameData.INSTALLER"];
    }
    function staticSet_INSTALLER(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.INSTALLER"] <- value;
        return value;
    };
    function staticGet_EXCEPTION() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.EXCEPTION" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.EXCEPTION"] <- null;
                ::jstatic["UserEmailEventNameData.EXCEPTION"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Exception");
            }
        }
        return ::jstatic["UserEmailEventNameData.EXCEPTION"];
    }
    function staticSet_EXCEPTION(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.EXCEPTION"] <- value;
        return value;
    };
    function staticGet_LOGGEDEXCEPTION() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.LOGGEDEXCEPTION" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.LOGGEDEXCEPTION"] <- null;
                ::jstatic["UserEmailEventNameData.LOGGEDEXCEPTION"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Logged Exception");
            }
        }
        return ::jstatic["UserEmailEventNameData.LOGGEDEXCEPTION"];
    }
    function staticSet_LOGGEDEXCEPTION(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.LOGGEDEXCEPTION"] <- value;
        return value;
    };
    function staticGet_ERROR() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.ERROR" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.ERROR"] <- null;
                ::jstatic["UserEmailEventNameData.ERROR"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Error");
            }
        }
        return ::jstatic["UserEmailEventNameData.ERROR"];
    }
    function staticSet_ERROR(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.ERROR"] <- value;
        return value;
    };
    function staticGet_OUTOFMEMORY() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.OUTOFMEMORY" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.OUTOFMEMORY"] <- null;
                ::jstatic["UserEmailEventNameData.OUTOFMEMORY"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Out Of Memory Error");
            }
        }
        return ::jstatic["UserEmailEventNameData.OUTOFMEMORY"];
    }
    function staticSet_OUTOFMEMORY(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.OUTOFMEMORY"] <- value;
        return value;
    };
    function staticGet_ADMINGENERATINGSTATICPAGES() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.ADMINGENERATINGSTATICPAGES" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.ADMINGENERATINGSTATICPAGES"] <- null;
                ::jstatic["UserEmailEventNameData.ADMINGENERATINGSTATICPAGES"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Admin Generating Static Pages");
            }
        }
        return ::jstatic["UserEmailEventNameData.ADMINGENERATINGSTATICPAGES"];
    }
    function staticSet_ADMINGENERATINGSTATICPAGES(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.ADMINGENERATINGSTATICPAGES"] <- value;
        return value;
    };
    function staticGet_STOREERROROCCURRED() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.STOREERROROCCURRED" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.STOREERROROCCURRED"] <- null;
                ::jstatic["UserEmailEventNameData.STOREERROROCCURRED"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Error Occurred");
            }
        }
        return ::jstatic["UserEmailEventNameData.STOREERROROCCURRED"];
    }
    function staticSet_STOREERROROCCURRED(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.STOREERROROCCURRED"] <- value;
        return value;
    };
    function staticGet_STOREOUTOFMEMORY() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.STOREOUTOFMEMORY" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.STOREOUTOFMEMORY"] <- null;
                ::jstatic["UserEmailEventNameData.STOREOUTOFMEMORY"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Out Of Memory Error");
            }
        }
        return ::jstatic["UserEmailEventNameData.STOREOUTOFMEMORY"];
    }
    function staticSet_STOREOUTOFMEMORY(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.STOREOUTOFMEMORY"] <- value;
        return value;
    };
    function staticGet_STORECREATED() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.STORECREATED" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.STORECREATED"] <- null;
                ::jstatic["UserEmailEventNameData.STORECREATED"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Created");
            }
        }
        return ::jstatic["UserEmailEventNameData.STORECREATED"];
    }
    function staticSet_STORECREATED(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.STORECREATED"] <- value;
        return value;
    };
    function staticGet_STOREOPENED() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.STOREOPENED" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.STOREOPENED"] <- null;
                ::jstatic["UserEmailEventNameData.STOREOPENED"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Opened");
            }
        }
        return ::jstatic["UserEmailEventNameData.STOREOPENED"];
    }
    function staticSet_STOREOPENED(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.STOREOPENED"] <- value;
        return value;
    };
    function staticGet_STORECLOSED() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.STORECLOSED" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.STORECLOSED"] <- null;
                ::jstatic["UserEmailEventNameData.STORECLOSED"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Closed");
            }
        }
        return ::jstatic["UserEmailEventNameData.STORECLOSED"];
    }
    function staticSet_STORECLOSED(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.STORECLOSED"] <- value;
        return value;
    };
    function staticGet_STOREGENERATINGSTATICPAGES() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.STOREGENERATINGSTATICPAGES" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.STOREGENERATINGSTATICPAGES"] <- null;
                ::jstatic["UserEmailEventNameData.STOREGENERATINGSTATICPAGES"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Generating Static Pages");
            }
        }
        return ::jstatic["UserEmailEventNameData.STOREGENERATINGSTATICPAGES"];
    }
    function staticSet_STOREGENERATINGSTATICPAGES(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.STOREGENERATINGSTATICPAGES"] <- value;
        return value;
    };
    function staticGet_PRODUCTISOUT() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.PRODUCTISOUT" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.PRODUCTISOUT"] <- null;
                ::jstatic["UserEmailEventNameData.PRODUCTISOUT"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Is Out");
            }
        }
        return ::jstatic["UserEmailEventNameData.PRODUCTISOUT"];
    }
    function staticSet_PRODUCTISOUT(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.PRODUCTISOUT"] <- value;
        return value;
    };
    function staticGet_PRODUCTISAVAILABLE() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.PRODUCTISAVAILABLE" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.PRODUCTISAVAILABLE"] <- null;
                ::jstatic["UserEmailEventNameData.PRODUCTISAVAILABLE"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Is Available");
            }
        }
        return ::jstatic["UserEmailEventNameData.PRODUCTISAVAILABLE"];
    }
    function staticSet_PRODUCTISAVAILABLE(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.PRODUCTISAVAILABLE"] <- value;
        return value;
    };
    function staticGet_PRODUCTISOLD() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.PRODUCTISOLD" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.PRODUCTISOLD"] <- null;
                ::jstatic["UserEmailEventNameData.PRODUCTISOLD"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Is Old");
            }
        }
        return ::jstatic["UserEmailEventNameData.PRODUCTISOLD"];
    }
    function staticSet_PRODUCTISOLD(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.PRODUCTISOLD"] <- value;
        return value;
    };
    function staticGet_PRODUCTISONSALE() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.PRODUCTISONSALE" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.PRODUCTISONSALE"] <- null;
                ::jstatic["UserEmailEventNameData.PRODUCTISONSALE"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Is On Sale");
            }
        }
        return ::jstatic["UserEmailEventNameData.PRODUCTISONSALE"];
    }
    function staticSet_PRODUCTISONSALE(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.PRODUCTISONSALE"] <- value;
        return value;
    };
    function staticGet_PRODUCTSALEISOVER() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.PRODUCTSALEISOVER" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.PRODUCTSALEISOVER"] <- null;
                ::jstatic["UserEmailEventNameData.PRODUCTSALEISOVER"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Sale Is Over");
            }
        }
        return ::jstatic["UserEmailEventNameData.PRODUCTSALEISOVER"];
    }
    function staticSet_PRODUCTSALEISOVER(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.PRODUCTSALEISOVER"] <- value;
        return value;
    };
    function staticGet_ORDERPREPROCESSING() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.ORDERPREPROCESSING" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.ORDERPREPROCESSING"] <- null;
                ::jstatic["UserEmailEventNameData.ORDERPREPROCESSING"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1(::OrderHistoryData.staticGet_PREPROCESSING());
            }
        }
        return ::jstatic["UserEmailEventNameData.ORDERPREPROCESSING"];
    }
    function staticSet_ORDERPREPROCESSING(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.ORDERPREPROCESSING"] <- value;
        return value;
    };
    function staticGet_ORDERPROCESSING() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.ORDERPROCESSING" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.ORDERPROCESSING"] <- null;
                ::jstatic["UserEmailEventNameData.ORDERPROCESSING"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1(::OrderHistoryData.staticGet_PROCESSING());
            }
        }
        return ::jstatic["UserEmailEventNameData.ORDERPROCESSING"];
    }
    function staticSet_ORDERPROCESSING(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.ORDERPROCESSING"] <- value;
        return value;
    };
    function staticGet_ORDERCANCELLED() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.ORDERCANCELLED" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.ORDERCANCELLED"] <- null;
                ::jstatic["UserEmailEventNameData.ORDERCANCELLED"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1(::OrderHistoryData.staticGet_CANCELLED());
            }
        }
        return ::jstatic["UserEmailEventNameData.ORDERCANCELLED"];
    }
    function staticSet_ORDERCANCELLED(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.ORDERCANCELLED"] <- value;
        return value;
    };
    function staticGet_ORDERPARTIALLYSHIPPED() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.ORDERPARTIALLYSHIPPED" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.ORDERPARTIALLYSHIPPED"] <- null;
                ::jstatic["UserEmailEventNameData.ORDERPARTIALLYSHIPPED"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1(::OrderHistoryData.staticGet_PARTIALLYSHIPPED());
            }
        }
        return ::jstatic["UserEmailEventNameData.ORDERPARTIALLYSHIPPED"];
    }
    function staticSet_ORDERPARTIALLYSHIPPED(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.ORDERPARTIALLYSHIPPED"] <- value;
        return value;
    };
    function staticGet_ORDERSHIPPED() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.ORDERSHIPPED" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.ORDERSHIPPED"] <- null;
                ::jstatic["UserEmailEventNameData.ORDERSHIPPED"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1(::OrderHistoryData.staticGet_SHIPPED());
            }
        }
        return ::jstatic["UserEmailEventNameData.ORDERSHIPPED"];
    }
    function staticSet_ORDERSHIPPED(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.ORDERSHIPPED"] <- value;
        return value;
    };
    function staticGet_QUOTEREQUEST() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.QUOTEREQUEST" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.QUOTEREQUEST"] <- null;
                ::jstatic["UserEmailEventNameData.QUOTEREQUEST"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("Quote Request");
            }
        }
        return ::jstatic["UserEmailEventNameData.QUOTEREQUEST"];
    }
    function staticSet_QUOTEREQUEST(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.QUOTEREQUEST"] <- value;
        return value;
    };
    function staticGet_NEWPASSWORD() {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) {
            ::jclinit(::UserEmailEventNameData);
            if (!("UserEmailEventNameData.NEWPASSWORD" in ::jstatic)) {
                ::jstatic["UserEmailEventNameData.NEWPASSWORD"] <- null;
                ::jstatic["UserEmailEventNameData.NEWPASSWORD"] <- ::UserEmailEventNameData().jinit_UserEmailEventNameData_1("New Password");
            }
        }
        return ::jstatic["UserEmailEventNameData.NEWPASSWORD"];
    }
    function staticSet_NEWPASSWORD(value) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::jstatic["UserEmailEventNameData.NEWPASSWORD"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UserEmailEventNameData, ["userNameEvenNameHashMap", "nextId", "INSTALLER", "EXCEPTION", "LOGGEDEXCEPTION", "ERROR", "OUTOFMEMORY", "ADMINGENERATINGSTATICPAGES", "STOREERROROCCURRED", "STOREOUTOFMEMORY", "STORECREATED", "STOREOPENED", "STORECLOSED", "STOREGENERATINGSTATICPAGES", "PRODUCTISOUT", "PRODUCTISAVAILABLE", "PRODUCTISOLD", "PRODUCTISONSALE", "PRODUCTSALEISOVER", "ORDERPREPROCESSING", "ORDERPROCESSING", "ORDERCANCELLED", "ORDERPARTIALLYSHIPPED", "ORDERSHIPPED", "QUOTEREQUEST", "NEWPASSWORD"]);
    }
    

    function jinit_UserEmailEventNameData_1(eventHandlerName) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventNameData();
        this.eventHandlerName = eventHandlerName;
        this.initNextId_0();
        ::UserEmailEventNameData.staticGet_userNameEvenNameHashMap().put_2(this.eventHandlerName, this);
        return this;
    }
    

    function initNextId_0() {
        this.eventNameId = ::UserEmailEventNameData.staticGet_nextId();
        ::UserEmailEventNameData.staticSet_nextId(::jint(::UserEmailEventNameData.staticGet_nextId() + 1));
    }
    

    function isEvent_1(userEmailEventNameString) {
        return ::UserEmailEventNameData.staticGet_userNameEvenNameHashMap().containsKey_1(userEmailEventNameString);
    }
    

    function getInstance_1(userEmailEventNameString) {
        if (::UserEmailEventNameData.jclinitstate[0] != 3) ::jclinit(::UserEmailEventNameData);
        local userEmailEventNameData = ::UserEmailEventNameData.staticGet_userNameEvenNameHashMap().get_1(userEmailEventNameString);
        if ((userEmailEventNameData == null)) {
            throw ::Exception().jinit_Exception_0();
        } else {
            return userEmailEventNameData;
        }
    }
    

    function toString_0() {
        return this.eventHandlerName;
    }
}


