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
// package org.allbinary.business.context.modules.storefront

::StoreFront <- class(::JObject) {
    static jclassname = "StoreFront";
    static jpackage = "org.allbinary.business.context.modules.storefront";
    static jinterfaces = " StoreFrontInterface ";
    static jclinitstate = [0, "StoreFront"];
    logUtil = null;
    commonStrings = null;
    directory = null;
    stringUtil = null;
    abPathUtil = null;
    name = null;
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
    contextConfigurationInterface = null;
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
    MINCHAR = 0;
    MINSTORENAMELENGTH = 0;
    MAXCHAR = 0;
    EMPTY_STRING = null;
    ONE_EMPTY_STRING_ARRAY = null;

    function initFields_StoreFront() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.directory = ::Directory.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.abPathUtil = ::AbPathUtil.getInstance_0();
        this.name = this.stringUtil.EMPTY_STRING;
        this.basketName = this.stringUtil.EMPTY_STRING;
        this.homeHostName = this.stringUtil.EMPTY_STRING;
        this.homeHostNamePath = this.abPathUtil.NO_ABPATH;
        this.hostName = this.stringUtil.EMPTY_STRING;
        this.hostNamePath = this.abPathUtil.NO_ABPATH;
        this.testHomeHostName = this.stringUtil.EMPTY_STRING;
        this.testHomeHostNamePath = this.abPathUtil.NO_ABPATH;
        this.testHostName = this.stringUtil.EMPTY_STRING;
        this.testHostNamePath = this.abPathUtil.NO_ABPATH;
        this.imagePath = this.abPathUtil.NO_ABPATH;
        this.staticPath = this.abPathUtil.NO_ABPATH;
        this.categoryPath = this.abPathUtil.NO_ABPATH;
        this.inventoryControl = this.stringUtil.EMPTY_STRING;
        ;
        this.subStores = this.stringUtil.EMPTY_STRING;
        this.tagLocation = this.stringUtil.EMPTY_STRING;
        this.packageLocation = this.stringUtil.EMPTY_STRING;
        this.ftp = this.stringUtil.EMPTY_STRING;
        this.ftpPath = this.abPathUtil.NO_ABPATH;
        this.ftpUserName = this.stringUtil.EMPTY_STRING;
        this.ftpPassword = this.stringUtil.EMPTY_STRING;
        this.testFtp = this.stringUtil.EMPTY_STRING;
        this.testFtpPath = this.abPathUtil.NO_ABPATH;
        this.testFtpUserName = this.stringUtil.EMPTY_STRING;
        this.testFtpPassword = this.stringUtil.EMPTY_STRING;
        this.timeCreated = this.stringUtil.EMPTY_STRING;
        this.lastModified = this.stringUtil.EMPTY_STRING;
        this.MINCHAR = 0;
        this.MINSTORENAMELENGTH = 1;
        this.MAXCHAR = 255;
        this.EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.ONE_EMPTY_STRING_ARRAY = ::StringUtil.getInstance_0().ONE_EMPTY_STRING_ARRAY;
    }
    function staticGet_RESOURCES() {
        if (::StoreFront.jclinitstate[0] != 3) {
            ::jclinit(::StoreFront);
            if (!("StoreFront.RESOURCES" in ::jstatic)) {
                ::jstatic["StoreFront.RESOURCES"] <- null;
                ::jstatic["StoreFront.RESOURCES"] <- (" Resources" + ::AbPathData.getInstance_0().SEPARATOR);
            }
        }
        return ::jstatic["StoreFront.RESOURCES"];
    }
    function staticSet_RESOURCES(value) {
        if (::StoreFront.jclinitstate[0] != 3) ::jclinit(::StoreFront);
        ::jstatic["StoreFront.RESOURCES"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreFront, ["RESOURCES"]);
    }
    

    function jinit_StoreFront_0() {
        if (::StoreFront.jclinitstate[0] != 3) ::jclinit(::StoreFront);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFront();
        this.contextConfigurationInterface = ::ContextConfiguration().jinit_ContextConfiguration_0();
        return this;
    }
    

    // jquirrel overload: HttpServletRequest
    function jinit_StoreFront_1_jo1(request) {
        if (::StoreFront.jclinitstate[0] != 3) ::jclinit(::StoreFront);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFront();
        this.getFormData_1(::RequestParams().jinit_RequestParams_1(request).toHashMap_0());
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3("TWB- needs update for adding and updating context configuration - currently defaults to admin context config", this, "StoreFront");
        }
        this.setContextConfigurationInterface_1(::ContextConfigurationInterfaceFactory.getInstance_0().getInstance_1("Admin"));
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_StoreFront_1_jo2(hashMap) {
        if (::StoreFront.jclinitstate[0] != 3) ::jclinit(::StoreFront);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFront();
        this.getFormData_1(hashMap);
        local domDocumentString = hashMap.get_1(::StoreFrontData.getInstance_0().CONFIGURATION);
        if ((domDocumentString == null)) {
            local document = ::DomDocumentHelper.create_1(domDocumentString);
            this.setContextConfigurationInterface_1(::ContextConfigurationInterfaceFactory.getInstance_0().getInstance_1(document));
        }
        return this;
    }

    // Quirrel: Java overloads of jinit_StoreFront_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_StoreFront_1(jarg0) {
        if (::jquirreloverload([jarg0], "HttpServletRequest")) return this.jinit_StoreFront_1_jo1(jarg0);
        return this.jinit_StoreFront_1_jo2(jarg0);
    }
    

    function isColumn_1(columnName) {
        if (((::jcall(columnName, "compareTo_1", ::StoreFrontData.getInstance_0().NAME) == 0) || (::jcall(columnName, "compareTo_1", ::UserData.staticGet_MAINEMAIL()) == 0))) {
            return true;
        } else {
            return false;
        }
    }
    

    function createPath_2(key, hashMap) {
        return ::AbPath().jinit_AbPath_2(this.create_3(this.EMPTY_STRING, key, hashMap), ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function createPath_3(append, key, hashMap) {
        return ::AbPath().jinit_AbPath_2(this.create_3(append, key, hashMap), ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function get_2(key, hashMap) {
        return this.create_3(this.EMPTY_STRING, key, hashMap);
    }
    

    function create_3(append, key, hashMap) {
        local path = hashMap.get_1(key);
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", path)) {
            return this.EMPTY_STRING;
        } else {
            if (this.isColumn_1(path)) {
                return (::jstr(hashMap.get_1(path)) + append);
            } else {
                return path;
            }
        }
    }
    

    function getFormData_1(storeHashMap) {
        local storeFrontData = ::StoreFrontData.getInstance_0();
        this.name = storeHashMap.get_1(storeFrontData.NAME);
        this.basketName = storeHashMap.get_1(storeFrontData.NAME);
        this.homeHostName = storeHashMap.get_1(storeFrontData.HOMEHOSTNAME);
        this.homeHostNamePath = this.createPath_2(storeFrontData.HOMEHOSTNAMEPATH, storeHashMap);
        this.hostName = storeHashMap.get_1(storeFrontData.HOSTNAME);
        this.hostNamePath = this.createPath_2(storeFrontData.HOSTNAMEPATH, storeHashMap);
        this.testHomeHostName = storeHashMap.get_1(storeFrontData.TESTHOMEHOSTNAME);
        this.testHomeHostNamePath = this.createPath_2(storeFrontData.TESTHOMEHOSTNAMEPATH, storeHashMap);
        this.testHostName = storeHashMap.get_1(storeFrontData.TESTHOSTNAME);
        this.testHostNamePath = this.createPath_2(storeFrontData.TESTHOSTNAMEPATH, storeHashMap);
        this.imagePath = this.createPath_3(::StoreFront.staticGet_RESOURCES(), storeFrontData.IMAGEPATH, storeHashMap);
        this.staticPath = this.createPath_3((" Products" + ::AbPathData.getInstance_0().SEPARATOR), storeFrontData.STATICPATH, storeHashMap);
        this.categoryPath = this.createPath_3(::StoreFront.staticGet_RESOURCES(), storeFrontData.CATEGORYPATH, storeHashMap);
        this.inventoryControl = storeHashMap.get_1(storeFrontData.INVENTORYCONTROL);
        this.subStores = storeHashMap.get_1(storeFrontData.SUBSTORES);
        this.tagLocation = storeHashMap.get_1(storeFrontData.TAGLOCATION);
        this.packageLocation = storeHashMap.get_1(storeFrontData.PACKAGELOCATION);
        this.ftp = storeHashMap.get_1(storeFrontData.FTP);
        this.ftpPath = this.createPath_2(storeFrontData.FTPPATH, storeHashMap);
        this.ftpUserName = storeHashMap.get_1(storeFrontData.FTPUSERNAME);
        this.ftpPassword = storeHashMap.get_1(storeFrontData.FTPPASSWORD);
        this.testFtp = storeHashMap.get_1(storeFrontData.TESTFTP);
        this.testFtpPath = this.createPath_2(storeFrontData.TESTFTPPATH, storeHashMap);
        this.testFtpUserName = storeHashMap.get_1(storeFrontData.TESTFTPUSERNAME);
        this.testFtpPassword = storeHashMap.get_1(storeFrontData.TESTFTPPASSWORD);
        this.timeCreated = storeHashMap.get_1(::EntryData.getInstance_0().TIMECREATED);
        this.lastModified = storeHashMap.get_1(::EntryData.getInstance_0().LASTMODIFIED);
    }
    

    function isNameValid_0() {
        if (!::StringValidationUtil.getInstance_0().isValidRequired_3(this.name, this.MINSTORENAMELENGTH, this.MAXCHAR)) {
            return false;
        } else {
            local isEscapedCharactersContained = false;
            local storeNameEscaped = ::StringEscapeUtils.escapeHtml3_1(this.name);
            if ((::jcall(this.name, "compareTo_1", storeNameEscaped) != 0)) {
                isEscapedCharactersContained = true;
            }
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            local isSpacesContained = false;
            if (stringValidationUtil.containsSpaces_1(this.name)) {
                isSpacesContained = true;
            }
            if ((isSpacesContained || isEscapedCharactersContained)) {
                local hashMap = ::SpecialCharacterUtil.getHashMap_0();
                hashMap.put_2([::CommonSeps.getInstance_0().SPACE], this.ONE_EMPTY_STRING_ARRAY);
                this.name = ::Replace().jinit_Replace_1(hashMap).all_1(this.name);
            }
        }
        return true;
    }
    

    function isValid_0() {
        local valid = true;
        valid = this.isNameValid_0();
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (!stringValidationUtil.isValidRequired_3(this.basketName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.homeHostName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.homeHostNamePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.hostName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(::jcall(this.hostNamePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.testHomeHostName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.testHomeHostNamePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.testHostName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.testHostNamePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(::jcall(this.imagePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(::jcall(this.staticPath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(::jcall(this.categoryPath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.inventoryControl, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.subStores, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.tagLocation, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.packageLocation, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.ftp, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.ftpPath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.ftpUserName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.ftpPassword, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.testFtp, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.testFtpPath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.testFtpUserName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.testFtpPassword, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if ((::jcall(valid, "booleanValue_0") == true)) {
            return true;
        } else {
            return false;
        }
    }
    

    function nameValidationInfo_0() {
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (!stringValidationUtil.isValidRequired_3(this.name, this.MINCHAR, this.MAXCHAR)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Name is invalid. Must be < ");
            stringBuffer.appendint_1(this.MAXCHAR);
            stringBuffer.append_1(" and > 0 characters.<br>");
            return ::jcall(stringBuffer, "toString_0");
        }
        return this.EMPTY_STRING;
    }
    

    function validationInfo_0() {
        try {
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.nameValidationInfo_0());
            if (!stringValidationUtil.isValidRequired_3(this.basketName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1("Basket name is invalid. Must be < ");
                stringBuffer.appendint_1(this.MAXCHAR);
                stringBuffer.append_1(" and > 0 characters.<br>");
            }
            if (!stringValidationUtil.isValidRequired_3(this.homeHostName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1("Home host name is invalid. Must be < ");
                stringBuffer.appendint_1(this.MAXCHAR);
                stringBuffer.append_1(" and > 0 characters.<br>");
            }
            if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.homeHostNamePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1("Home host name path is invalid. Must be < ");
                stringBuffer.appendint_1(this.MAXCHAR);
                stringBuffer.append_1(" and > 0 characters.<br>");
            }
            if (!stringValidationUtil.isValidRequired_3(this.hostName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1("Host name is invalid. Must be < ");
                stringBuffer.appendint_1(this.MAXCHAR);
                stringBuffer.append_1(" and > 0 characters.<br>");
            }
            if (!stringValidationUtil.isValidRequired_3(::jcall(this.hostNamePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1("Host name path is invalid. Must be < ");
                stringBuffer.appendint_1(this.MAXCHAR);
                stringBuffer.append_1(" and > 0 characters.<br>");
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.testHomeHostName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Test home host name is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.testHomeHostNamePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Test home host name path is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.testHostName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Test host name is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.testHostNamePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Test host name path is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidRequired_3(::jcall(this.imagePath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Image path is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidRequired_3(::jcall(this.staticPath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Static path is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidRequired_3(::jcall(this.categoryPath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Category path is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidRequired_3(this.inventoryControl, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Inventory control is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.subStores, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Sub stores is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.tagLocation, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Tag location is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidRequired_3(this.packageLocation, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Package location is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.ftp, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Ftp is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.ftpPath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Ftp path is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.ftpUserName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Ftp username is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.ftpPassword, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Ftp password is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.testFtp, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Test ftp is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(::jcall(this.testFtpPath, "toString_0"), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Test ftp Path is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.testFtpUserName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Test ftp username is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired_3(this.testFtpPassword, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append_1((("Test ftp password is invalid. Must be < " + ::jstr(this.MAXCHAR)) + " and > 0 characters.<br>"));
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getTestHtmlPath_0() {
        return (::URLGLOBALS.getTestHtmlPath_0() + this.getCurrentHostNamePath_0());
    }
    

    function getCurrentHostName_0() {
        local location = this.EMPTY_STRING;
        if (::URLGLOBALS.isTestingMode_0()) {
            location = this.getTestHostName_0();
        } else {
            location = this.getHostName_0();
        }
        return location;
    }
    

    function getCurrentHostNamePath_0() {
        local location = this.EMPTY_STRING;
        if (::URLGLOBALS.isTestingMode_0()) {
            location = this.getTestHostNamePath_0();
        } else {
            location = this.getHostNamePath_0();
        }
        return location;
    }
    

    function getCurrentHomeHostName_0() {
        local location = this.EMPTY_STRING;
        if (::URLGLOBALS.isTestingMode_0()) {
            location = this.getTestHomeHostName_0();
        } else {
            location = this.getHomeHostName_0();
        }
        return location;
    }
    

    function getCurrentHomeHostNamePath_0() {
        local location = this.EMPTY_STRING;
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
    

    function getBasketName_0() {
        return this.basketName;
    }
    

    function getHomeHostName_0() {
        return this.homeHostName;
    }
    

    function getHomeHostNamePath_0() {
        return ::jcall(this.homeHostNamePath, "toString_0");
    }
    

    function getHostName_0() {
        return this.hostName;
    }
    

    function getHostNamePath_0() {
        return ::jcall(this.hostNamePath, "toString_0");
    }
    

    function getTestHomeHostName_0() {
        return this.testHomeHostName;
    }
    

    function getTestHomeHostNamePath_0() {
        return ::jcall(this.testHomeHostNamePath, "toString_0");
    }
    

    function getTestHostName_0() {
        return this.testHostName;
    }
    

    function getTestHostNamePath_0() {
        return ::jcall(this.testHostNamePath, "toString_0");
    }
    

    function getStaticPath_0() {
        return ::jcall(this.staticPath, "toString_0");
    }
    

    function getCategoryPath_0() {
        return ::jcall(this.categoryPath, "toString_0");
    }
    

    function getInventoryControl_0() {
        return this.inventoryControl;
    }
    

    function getSubStores_0() {
        try {
            local tokenizer = ::Tokenizer().jinit_Tokenizer_1(::CommonSeps.getInstance_0().SEMICOLON);
            local subStoreVector = tokenizer.getTokensFromString_2(this.subStores, ::BasicArrayListD().jinit_BasicArrayListD_0());
            return subStoreVector;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            throw e;
            } else {
                throw jcaught1;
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
        return ::jcall(this.ftpPath, "toString_0");
    }
    

    function getTestFtpPath_0() {
        return ::jcall(this.testFtpPath, "toString_0");
    }
    

    function getTimeCreated_0() {
        return this.timeCreated;
    }
    

    function getLastModified_0() {
        return this.lastModified;
    }
    

    function setName_1(value) {
        this.name = value;
    }
    

    function setBasketName_1(value) {
        this.basketName = value;
    }
    

    function setHomeHostName_1(value) {
        this.homeHostName = value;
    }
    

    function setHomeHostNamePath_1(value) {
        this.homeHostNamePath = ::AbPath().jinit_AbPath_2(value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function setHostName_1(value) {
        this.hostName = value;
    }
    

    function setHostNamePath_1(value) {
        this.hostNamePath = ::AbPath().jinit_AbPath_2(value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function setTestHomeHostName_1(value) {
        this.testHomeHostName = value;
    }
    

    function setTestHomeHostNamePath_1(value) {
        this.testHomeHostNamePath = ::AbPath().jinit_AbPath_2(value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function setTestHostName_1(value) {
        this.testHostName = value;
    }
    

    function setTestHostNamePath_1(value) {
        this.testHostNamePath = ::AbPath().jinit_AbPath_2(value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function setImagePath_1(value) {
        this.imagePath = ::AbPath().jinit_AbPath_2(value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function setStaticPath_1(value) {
        this.staticPath = ::AbPath().jinit_AbPath_2(value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function setCategoryPath_1(value) {
        this.categoryPath = ::AbPath().jinit_AbPath_2(value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function setSubStores_1(value) {
        this.subStores = value;
    }
    

    function setTagLocation_1(value) {
        this.tagLocation = value;
    }
    

    function setPackageLocation_1(value) {
        this.packageLocation = value;
    }
    

    function setInventoryControl_1(value) {
        this.inventoryControl = value;
    }
    

    function getPackageLocation_1(value) {
        this.packageLocation = value;
    }
    

    function setFtp_1(value) {
        this.ftp = value;
    }
    

    function setFtpUserName_1(value) {
        this.ftpUserName = value;
    }
    

    function setFtpPassword_1(value) {
        this.ftpPassword = value;
    }
    

    function setTestFtp_1(value) {
        this.testFtp = value;
    }
    

    function setTestFtpUserName_1(value) {
        this.testFtpUserName = value;
    }
    

    function setTestFtpPassword_1(value) {
        this.testFtpPassword = value;
    }
    

    function setTimeCreated_1(value) {
        this.timeCreated = value;
    }
    

    function setLastModified_1(value) {
        this.lastModified = value;
    }
    

    function setFtpPath_1(value) {
        this.ftpPath = ::AbPath().jinit_AbPath_2(value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function setTestFtpPath_1(value) {
        this.testFtpPath = ::AbPath().jinit_AbPath_2(value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function createDirectories_0() {
        local storeAbPath = ::AbPath().jinit_AbPath_2((::URLGLOBALS.getWebappPath_0() + ::jstr(this.getCurrentHomeHostNamePath_0())), ::StringUtil.getInstance_0().EMPTY_STRING);
        if (!this.directory.create_1(storeAbPath)) {
            return false;
        }
        if (!this.directory.create_1(::AbPath().jinit_AbPath_2((storeAbPath + this.getCategoryPath_0()), ::StringUtil.getInstance_0().EMPTY_STRING))) {
            return false;
        }
        if (!this.directory.create_1(::AbPath().jinit_AbPath_2((storeAbPath + this.getStaticPath_0()), ::StringUtil.getInstance_0().EMPTY_STRING))) {
            return false;
        }
        return true;
    }
    

    function install_2(current, total) {
        try {
            if (!this.createDirectories_0()) {
                throw ::Exception().jinit_Exception_1("Unable to create store directories");
            }
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
            stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
            local viewPath = ::jcall(stringBuffer, "toString_0");
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(viewPath);
            stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().INSTALLPATH);
            local fromDirectoryAbPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(viewPath);
            stringBuffer.append_1("special");
            stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
            local fromSpecialDirectoryAbPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(viewPath);
            stringBuffer.append_1(this.getName_0());
            stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
            local toDirectoryAbPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
            if ((current == 0)) {
                if (!this.directory.create_1(toDirectoryAbPath)) {
                    throw ::Exception().jinit_Exception_1(("Unable to create store view directory: " + ::jcall(toDirectoryAbPath, "toString_0")));
                }
            }
            local viewTotal = ((::jint(total * 85)) / 100);
            local installTotal = ((::jint(total * 93)) / 100);
            if ((current < viewTotal)) {
                local file = ::AbFile.createAbFileFromAbPath_1(fromSpecialDirectoryAbPath);
                if (file.isDirectory_0()) {
                    local halfViewTotal = (viewTotal / 2);
                    if ((current < halfViewTotal)) {
                        this.installViews_4(fromSpecialDirectoryAbPath, toDirectoryAbPath, current, halfViewTotal);
                    } else if ((current < viewTotal)) {
                        this.installViews_4(fromDirectoryAbPath, toDirectoryAbPath, ::jint(current - halfViewTotal), ::jint(viewTotal - halfViewTotal));
                    }
                } else {
                    this.installViews_4(fromDirectoryAbPath, toDirectoryAbPath, current, viewTotal);
                }
            } else if ((current < installTotal)) {
                this.installResources_3(fromDirectoryAbPath, ::jint(current - viewTotal), ::jint(installTotal - viewTotal));
            } else {
                this.installMedia_3(fromDirectoryAbPath, ::jint(current - installTotal), ::jint(total - installTotal));
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "install()", e);
            }
            throw e;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function installViews_4(fromDirectoryAbPath, toDirectoryAbPath, current, total) {
        ::FileUtil.getInstance_0().copyDirectoryPortion_6(fromDirectoryAbPath, toDirectoryAbPath, true, false, current, total);
    }
    

    function installResources_3(fromDirectoryAbPath, current, total) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(fromDirectoryAbPath, "toString_0"));
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        stringBuffer.append_1("Resources");
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        local installCategoryAbPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
        stringBuffer.append_1(this.getCurrentHomeHostNamePath_0());
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        stringBuffer.append_1(this.getCategoryPath_0());
        local categoryAbPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
        ::FileUtil.getInstance_0().copyDirectoryPortion_6(installCategoryAbPath, categoryAbPath, true, false, current, total);
    }
    

    function installMedia_3(fromDirectoryAbPath, current, total) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(fromDirectoryAbPath, "toString_0"));
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().TEMPLATEPATH);
        stringBuffer.append_1("images");
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        local viewStoreImagesDirectoryAbPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
        local storeAbPath = ::AbPath().jinit_AbPath_2((::URLGLOBALS.getWebappPath_0() + ::jstr(this.getCurrentHomeHostNamePath_0())), ::StringUtil.getInstance_0().EMPTY_STRING);
        ::FileUtil.getInstance_0().copyDirectoryPortion_6(viewStoreImagesDirectoryAbPath, storeAbPath, true, false, current, total);
    }
    

    function toVector_0() {
        local dataVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        dataVector.add_1(this.name);
        dataVector.add_1(this.homeHostName);
        dataVector.add_1(::jcall(this.homeHostNamePath, "toString_0"));
        dataVector.add_1(this.hostName);
        dataVector.add_1(::jcall(this.hostNamePath, "toString_0"));
        dataVector.add_1(this.testHomeHostName);
        dataVector.add_1(::jcall(this.testHomeHostNamePath, "toString_0"));
        dataVector.add_1(this.testHostName);
        dataVector.add_1(::jcall(this.testHostNamePath, "toString_0"));
        dataVector.add_1(::jcall(this.imagePath, "toString_0"));
        dataVector.add_1(::jcall(this.staticPath, "toString_0"));
        dataVector.add_1(::jcall(this.categoryPath, "toString_0"));
        dataVector.add_1(this.inventoryControl);
        local contextConfigurationDomDocumentMapping = ::ContextConfigurationDomDocumentMapping().jinit_ContextConfigurationDomDocumentMapping_1(this.getContextConfigurationInterface_0());
        dataVector.add_1(contextConfigurationDomDocumentMapping.toDomDocumentString_0());
        dataVector.add_1(this.subStores);
        dataVector.add_1(this.tagLocation);
        dataVector.add_1(this.packageLocation);
        dataVector.add_1(this.ftp);
        dataVector.add_1(::jcall(this.ftpPath, "toString_0"));
        dataVector.add_1(this.ftpUserName);
        dataVector.add_1(this.ftpPassword);
        dataVector.add_1(this.testFtp);
        dataVector.add_1(::jcall(this.testFtpPath, "toString_0"));
        dataVector.add_1(this.testFtpUserName);
        dataVector.add_1(this.testFtpPassword);
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        dataVector.add_1(time);
        dataVector.add_1(time);
        return dataVector;
    }
    

    function toHashMap_0() {
        local storeFrontData = ::StoreFrontData.getInstance_0();
        local dataHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        dataHashMap.put_2(storeFrontData.NAME, this.name);
        dataHashMap.put_2(storeFrontData.HOMEHOSTNAME, this.homeHostName);
        dataHashMap.put_2(storeFrontData.HOMEHOSTNAMEPATH, ::jcall(this.homeHostNamePath, "toString_0"));
        dataHashMap.put_2(storeFrontData.HOSTNAME, this.hostName);
        dataHashMap.put_2(storeFrontData.HOSTNAMEPATH, ::jcall(this.hostNamePath, "toString_0"));
        dataHashMap.put_2(storeFrontData.TESTHOMEHOSTNAME, this.testHomeHostName);
        dataHashMap.put_2(storeFrontData.TESTHOMEHOSTNAMEPATH, ::jcall(this.testHomeHostNamePath, "toString_0"));
        dataHashMap.put_2(storeFrontData.TESTHOSTNAME, this.testHostName);
        dataHashMap.put_2(storeFrontData.TESTHOSTNAMEPATH, ::jcall(this.testHostNamePath, "toString_0"));
        dataHashMap.put_2(storeFrontData.IMAGEPATH, ::jcall(this.imagePath, "toString_0"));
        dataHashMap.put_2(storeFrontData.STATICPATH, ::jcall(this.staticPath, "toString_0"));
        dataHashMap.put_2(storeFrontData.CATEGORYPATH, ::jcall(this.categoryPath, "toString_0"));
        dataHashMap.put_2(storeFrontData.INVENTORYCONTROL, this.inventoryControl);
        local contextConfigurationDomDocumentMapping = ::ContextConfigurationDomDocumentMapping().jinit_ContextConfigurationDomDocumentMapping_1(this.getContextConfigurationInterface_0());
        dataHashMap.put_2(storeFrontData.CONFIGURATION, contextConfigurationDomDocumentMapping.toDomDocumentString_0());
        dataHashMap.put_2(storeFrontData.SUBSTORES, this.subStores);
        dataHashMap.put_2(storeFrontData.TAGLOCATION, this.tagLocation);
        dataHashMap.put_2(storeFrontData.PACKAGELOCATION, this.packageLocation);
        dataHashMap.put_2(storeFrontData.FTP, this.ftp);
        dataHashMap.put_2(storeFrontData.FTPPATH, ::jcall(this.ftpPath, "toString_0"));
        dataHashMap.put_2(storeFrontData.FTPUSERNAME, this.ftpUserName);
        dataHashMap.put_2(storeFrontData.FTPPASSWORD, this.ftpPassword);
        dataHashMap.put_2(storeFrontData.TESTFTP, this.testFtp);
        dataHashMap.put_2(storeFrontData.TESTFTPPATH, ::jcall(this.testFtpPath, "toString_0"));
        dataHashMap.put_2(storeFrontData.TESTFTPUSERNAME, this.testFtpUserName);
        dataHashMap.put_2(storeFrontData.TESTFTPPASSWORD, this.testFtpPassword);
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        dataHashMap.put_2(::EntryData.getInstance_0().LASTMODIFIED, time);
        return dataHashMap;
    }
    

    function getKey_0() {
        return this.getName_0();
    }
    

    function getContextConfigurationInterface_0() {
        return this.contextConfigurationInterface;
    }
    

    function setContextConfigurationInterface_1(contextConfigurationInterface) {
        this.contextConfigurationInterface = contextConfigurationInterface;
    }
}


