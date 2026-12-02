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
// package org.allbinary.business.context.modules.storefronts

::BasicStoreFront <- class(::JObject) {
    static jclassname = "BasicStoreFront";
    static jpackage = "org.allbinary.business.context.modules.storefronts";
    static jinterfaces = " BasicStoreFrontInterface ";
    name = null;
    userName = null;
    basketName = null;
    homeHostName = null;
    homeHostNamePath = null;
    hostName = null;
    hostNamePath = null;
    testHomeHostName = null;
    testHomeHostNamePath = null;
    testHostName = null;
    testHostNamePath = null;
    imagePath = null;
    staticPath = null;
    categoryPath = null;
    inventoryControl = null;
    subStores = null;
    tagLocation = null;
    packageLocation = null;
    ftp = null;
    ftpPath = null;
    ftpUserName = null;
    ftpPassword = null;
    testFtp = null;
    testFtpPath = null;
    testFtpUserName = null;
    testFtpPassword = null;
    timeCreated = null;
    lastModified = null;

    function initFields_BasicStoreFront() {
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
        ;
        ;
    }
    

    function jinit_BasicStoreFront_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicStoreFront();
        return this;
    }
    

    function jinit_BasicStoreFront_1(storeHashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicStoreFront();
        local storeFrontData = ::StoreFrontData.getInstance_0();
        this.name = storeHashMap.get_1(storeFrontData.NAME);
        this.userName = storeHashMap.get_1(::UserData.staticGet_USERNAME());
        this.basketName = storeHashMap.get_1(storeFrontData.NAME);
        this.homeHostName = storeHashMap.get_1(storeFrontData.HOMEHOSTNAME);
        this.homeHostNamePath = storeHashMap.get_1(storeFrontData.HOMEHOSTNAMEPATH);
        this.hostName = storeHashMap.get_1(storeFrontData.HOSTNAME);
        this.hostNamePath = storeHashMap.get_1(storeFrontData.HOSTNAMEPATH);
        this.testHomeHostName = storeHashMap.get_1(storeFrontData.TESTHOMEHOSTNAME);
        this.testHomeHostNamePath = storeHashMap.get_1(storeFrontData.TESTHOMEHOSTNAMEPATH);
        this.testHostName = storeHashMap.get_1(storeFrontData.TESTHOSTNAME);
        this.testHostNamePath = storeHashMap.get_1(storeFrontData.TESTHOSTNAMEPATH);
        this.imagePath = storeHashMap.get_1(storeFrontData.IMAGEPATH);
        this.staticPath = storeHashMap.get_1(storeFrontData.STATICPATH);
        this.categoryPath = storeHashMap.get_1(storeFrontData.CATEGORYPATH);
        this.inventoryControl = storeHashMap.get_1(storeFrontData.INVENTORYCONTROL);
        this.subStores = storeHashMap.get_1(storeFrontData.SUBSTORES);
        this.tagLocation = storeHashMap.get_1(storeFrontData.TAGLOCATION);
        this.packageLocation = storeHashMap.get_1(storeFrontData.PACKAGELOCATION);
        this.ftp = storeHashMap.get_1(storeFrontData.FTP);
        this.ftpPath = storeHashMap.get_1(storeFrontData.FTPPATH);
        this.ftpUserName = storeHashMap.get_1(storeFrontData.FTPUSERNAME);
        this.ftpPassword = storeHashMap.get_1(storeFrontData.FTPPASSWORD);
        this.testFtp = storeHashMap.get_1(storeFrontData.TESTFTP);
        this.testFtpPath = storeHashMap.get_1(storeFrontData.TESTFTPPATH);
        this.testFtpUserName = storeHashMap.get_1(storeFrontData.TESTFTPUSERNAME);
        this.testFtpPassword = storeHashMap.get_1(storeFrontData.TESTFTPPASSWORD);
        this.timeCreated = storeHashMap.get_1(::EntryData.getInstance_0().TIMECREATED);
        this.lastModified = storeHashMap.get_1(::EntryData.getInstance_0().LASTMODIFIED);
        return this;
    }
    

    function getTestHtmlPath_0() {
        return (::URLGLOBALS.getTestHtmlPath_0() + this.getCurrentHostNamePath_0());
    }
    

    function getCurrentHostName_0() {
        local location = null;
        if (::URLGLOBALS.isTestingMode_0()) {
            location = this.getTestHostName_0();
        } else {
            location = this.getHostName_0();
        }
        return location;
    }
    

    function getCurrentHostNamePath_0() {
        local location = null;
        if (::URLGLOBALS.isTestingMode_0()) {
            location = this.getTestHostNamePath_0();
        } else {
            location = this.getHostNamePath_0();
        }
        return location;
    }
    

    function getCurrentHomeHostName_0() {
        local location = null;
        if (::URLGLOBALS.isTestingMode_0()) {
            location = this.getTestHomeHostName_0();
        } else {
            location = this.getHomeHostName_0();
        }
        return location;
    }
    

    function getCurrentHomeHostNamePath_0() {
        local location = null;
        if (::URLGLOBALS.isTestingMode_0()) {
            location = this.getTestHomeHostNamePath_0();
        } else {
            location = this.getHomeHostNamePath_0();
        }
        return location;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getUserName_0() {
        return this.userName;
    }
    

    function getBasketName_0() {
        return this.basketName;
    }
    

    function getHomeHostName_0() {
        return this.homeHostName;
    }
    

    function getHomeHostNamePath_0() {
        return this.homeHostNamePath;
    }
    

    function getHostName_0() {
        return this.hostName;
    }
    

    function getHostNamePath_0() {
        return this.hostNamePath;
    }
    

    function getTestHomeHostName_0() {
        return this.testHomeHostName;
    }
    

    function getTestHomeHostNamePath_0() {
        return this.testHomeHostNamePath;
    }
    

    function getTestHostName_0() {
        return this.testHostName;
    }
    

    function getTestHostNamePath_0() {
        return this.testHostNamePath;
    }
    

    function getStaticPath_0() {
        return this.staticPath;
    }
    

    function getCategoryPath_0() {
        return this.categoryPath;
    }
    

    function getInventoryControl_0() {
        return this.inventoryControl;
    }
    

    function getSubStores_0() {
        try {
            local tokenizer = ::Tokenizer().jinit_Tokenizer_1(::CommonSeps.getInstance_0().SEMICOLON);
            local subStoreVector = tokenizer.getTokensFromString_2(this.subStores, ::BasicArrayListD().jinit_BasicArrayListD_0());
            return subStoreVector;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getTagLocation_0() {
        return this.tagLocation;
    }
    

    function getPackageLocation_0() {
        return this.packageLocation;
    }
    

    function getFtp_0() {
        return this.ftp;
    }
    

    function getFtpUserName_0() {
        return this.ftpUserName;
    }
    

    function getFtpPassword_0() {
        return this.ftpPassword;
    }
    

    function getTestFtp_0() {
        return this.testFtp;
    }
    

    function getTestFtpUserName_0() {
        return this.testFtpUserName;
    }
    

    function getTestFtpPassword_0() {
        return this.testFtpPassword;
    }
    

    function getFtpPath_0() {
        return this.ftpPath;
    }
    

    function getTestFtpPath_0() {
        return this.testFtpPath;
    }
    

    function getTimeCreated_0() {
        return this.timeCreated;
    }
    

    function getLastModified_0() {
        return this.lastModified;
    }
}


