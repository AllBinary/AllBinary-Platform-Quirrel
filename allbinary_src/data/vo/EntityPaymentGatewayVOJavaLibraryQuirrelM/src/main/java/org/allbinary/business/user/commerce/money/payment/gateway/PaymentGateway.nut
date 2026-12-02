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
// package org.allbinary.business.user.commerce.money.payment.gateway

::PaymentGateway <- class(::JObject) {
    static jclassname = "PaymentGateway";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway";
    static jinterfaces = " PaymentGatewayInterface ";
    storeName = null;
    name = null;
    enable = null;
    paymentMethod = null;
    mode = null;
    testProtocol = null;
    testServer = null;
    testPort = null;
    testPath = null;
    serverProtocol = null;
    server = null;
    serverPort = null;
    serverPath = null;
    timeout = null;
    userName = null;
    password = null;
    proxyProtocol = null;
    proxyServer = null;
    proxyPort = null;
    proxyPath = null;
    proxyUserName = null;
    proxyPassword = null;
    proxyTimeout = null;
    special1 = null;
    special2 = null;
    special3 = null;
    special4 = null;
    special5 = null;
    special6 = null;
    special7 = null;
    special8 = null;
    special9 = null;
    lastModified = null;
    timeEntered = null;

    function initFields_PaymentGateway() {
        this.storeName = null;
        this.name = null;
        this.enable = null;
        this.paymentMethod = null;
        this.mode = null;
        this.testProtocol = null;
        this.testServer = null;
        this.testPort = null;
        this.testPath = null;
        this.serverProtocol = null;
        this.server = null;
        this.serverPort = null;
        this.serverPath = null;
        this.timeout = null;
        this.userName = null;
        this.password = null;
        this.proxyProtocol = null;
        this.proxyServer = null;
        this.proxyPort = null;
        this.proxyPath = null;
        this.proxyUserName = null;
        this.proxyPassword = null;
        this.proxyTimeout = null;
        this.special1 = null;
        this.special2 = null;
        this.special3 = null;
        this.special4 = null;
        this.special5 = null;
        this.special6 = null;
        this.special7 = null;
        this.special8 = null;
        this.special9 = null;
        this.lastModified = null;
        this.timeEntered = null;
    }
    

    function jinit_PaymentGateway_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentGateway();
        this.getFormData_1(hashMap);
        return this;
    }
    

    function getFormData_1(hashMap) {
        local stringUtil = ::StringUtil.getInstance_0();
        local empty = stringUtil.EMPTY_STRING;
        this.storeName = hashMap.get_1(::jcall(::StoreFrontData.getInstance_0().NAME, "toString_0"));
        this.name = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"));
        this.enable = stringUtil.getNonNull_1(hashMap.get_1(::jcall(::EntryData.getInstance_0().ENABLE, "toString_0")));
        this.paymentMethod = stringUtil.getNonNull_1(hashMap.get_1(::jcall(::PaymentData.staticGet_METHOD(), "toString_0")));
        this.mode = stringUtil.getNonNull_1(hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_MODE(), "toString_0")));
        this.testProtocol = stringUtil.getNonNull_1(hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_TESTPROTOCOL(), "toString_0")));
        this.testServer = stringUtil.getNonNull_1(hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_TESTSERVER(), "toString_0")));
        this.testPort = stringUtil.getNonNull_1(hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_TESTPORT(), "toString_0")));
        this.testPath = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_TESTPATH(), "toString_0"));
        if ((this.testPath == null)) {
            this.testPath = empty;
        }
        this.serverProtocol = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SERVERPROTOCOL(), "toString_0"));
        if ((this.serverProtocol == null)) {
            this.serverProtocol = empty;
        }
        this.server = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SERVER(), "toString_0"));
        if ((this.server == null)) {
            this.server = empty;
        }
        this.serverPort = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SERVERPORT(), "toString_0"));
        if ((this.serverPort == null)) {
            this.serverPort = empty;
        }
        this.serverPath = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SERVERPATH(), "toString_0"));
        if ((this.serverPath == null)) {
            this.serverPath = empty;
        }
        this.userName = hashMap.get_1(::jcall(::UserData.staticGet_USERNAME(), "toString_0"));
        if ((this.userName == null)) {
            this.userName = empty;
        }
        this.password = hashMap.get_1(::jcall(::UserData.staticGet_PASSWORD(), "toString_0"));
        if ((this.password == null)) {
            this.password = empty;
        }
        this.timeout = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_TIMEOUT(), "toString_0"));
        if ((this.timeout == null)) {
            this.timeout = empty;
        }
        this.proxyProtocol = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_PROXYPROTOCOL(), "toString_0"));
        if ((this.proxyProtocol == null)) {
            this.proxyProtocol = empty;
        }
        this.proxyServer = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_PROXYSERVER(), "toString_0"));
        if ((this.proxyServer == null)) {
            this.proxyServer = empty;
        }
        this.proxyPort = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_PROXYPORT(), "toString_0"));
        if ((this.proxyPort == null)) {
            this.proxyPort = empty;
        }
        this.proxyPath = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_PROXYPATH(), "toString_0"));
        if ((this.proxyPath == null)) {
            this.proxyPath = empty;
        }
        this.proxyUserName = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_PROXYUSERNAME(), "toString_0"));
        if ((this.proxyUserName == null)) {
            this.proxyUserName = empty;
        }
        this.proxyPassword = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_PROXYPASSWORD(), "toString_0"));
        if ((this.proxyPassword == null)) {
            this.proxyPassword = empty;
        }
        this.proxyTimeout = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_PROXYTIMEOUT(), "toString_0"));
        if ((this.proxyTimeout == null)) {
            this.proxyTimeout = empty;
        }
        this.special1 = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL1(), "toString_0"));
        if ((this.special1 == null)) {
            this.special1 = empty;
        }
        this.special2 = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL2(), "toString_0"));
        if ((this.special2 == null)) {
            this.special2 = empty;
        }
        this.special3 = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL3(), "toString_0"));
        if ((this.special3 == null)) {
            this.special3 = empty;
        }
        this.special4 = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL4(), "toString_0"));
        if ((this.special4 == null)) {
            this.special4 = empty;
        }
        this.special5 = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL5(), "toString_0"));
        if ((this.special5 == null)) {
            this.special5 = empty;
        }
        this.special6 = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL6(), "toString_0"));
        if ((this.special6 == null)) {
            this.special6 = empty;
        }
        this.special7 = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL7(), "toString_0"));
        if ((this.special7 == null)) {
            this.special7 = empty;
        }
        this.special8 = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL8(), "toString_0"));
        if ((this.special8 == null)) {
            this.special8 = empty;
        }
        this.special9 = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL9(), "toString_0"));
        if ((this.special9 == null)) {
            this.special9 = empty;
        }
        this.lastModified = hashMap.get_1(::jcall(::EntryData.getInstance_0().LASTMODIFIED, "toString_0"));
        if ((this.lastModified == null)) {
            this.lastModified = empty;
        }
        this.timeEntered = hashMap.get_1(::jcall(::EntryData.getInstance_0().TIMECREATED, "toString_0"));
        if ((this.timeEntered == null)) {
            this.timeEntered = empty;
        }
    }
    

    function getStoreName_0() {
        return this.storeName;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getEnable_0() {
        return this.enable;
    }
    

    function getPaymentMethod_0() {
        return this.paymentMethod;
    }
    

    function getMode_0() {
        return this.mode;
    }
    

    function getTestProtocol_0() {
        return this.testProtocol;
    }
    

    function getTestServer_0() {
        return this.testServer;
    }
    

    function getTestPort_0() {
        return this.testPort;
    }
    

    function getTestPath_0() {
        return this.testPath;
    }
    

    function getServerProtocol_0() {
        return this.serverProtocol;
    }
    

    function getServer_0() {
        return this.server;
    }
    

    function getServerPort_0() {
        return this.serverPort;
    }
    

    function getServerPath_0() {
        return this.serverPath;
    }
    

    function getUserName_0() {
        return this.userName;
    }
    

    function getPassword_0() {
        return this.password;
    }
    

    function getProxyProtocol_0() {
        return this.proxyProtocol;
    }
    

    function getProxyServer_0() {
        return this.proxyServer;
    }
    

    function getProxyPath_0() {
        return this.proxyPath;
    }
    

    function getProxyPort_0() {
        return this.proxyPort;
    }
    

    function getProxyUserName_0() {
        return this.proxyUserName;
    }
    

    function getProxyPassword_0() {
        return this.proxyPassword;
    }
    

    function getTimeout_0() {
        return this.timeout;
    }
    

    function getProxyTimeout_0() {
        return this.proxyTimeout;
    }
    

    function getSpecial1_0() {
        return this.special1;
    }
    

    function getSpecial2_0() {
        return this.special2;
    }
    

    function getSpecial3_0() {
        return this.special3;
    }
    

    function getSpecial4_0() {
        return this.special4;
    }
    

    function getSpecial5_0() {
        return this.special5;
    }
    

    function getSpecial6_0() {
        return this.special6;
    }
    

    function getSpecial7_0() {
        return this.special7;
    }
    

    function getSpecial8_0() {
        return this.special8;
    }
    

    function getSpecial9_0() {
        return this.special9;
    }
    

    function getLastModified_0() {
        return this.lastModified;
    }
    

    function getTimeEntered_0() {
        return this.timeEntered;
    }
    

    function setEnable_1(value) {
        this.enable = value;
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
    }
    

    function setName_1(value) {
        this.name = value;
    }
    

    function setPaymentMethod_1(value) {
        this.paymentMethod = value;
    }
    

    function setMode_1(value) {
        this.mode = value;
    }
    

    function setTestProtocol_1(value) {
        this.testProtocol = value;
    }
    

    function setTestServer_1(value) {
        this.testServer = value;
    }
    

    function setTestPort_1(value) {
        this.testPort = value;
    }
    

    function setTestPath_1(value) {
        this.testPath = value;
    }
    

    function setServerProtocol_1(value) {
        this.serverProtocol = value;
    }
    

    function setServer_1(value) {
        this.server = value;
    }
    

    function setServerPort_1(value) {
        this.serverPort = value;
    }
    

    function setServerPath_1(value) {
        this.serverPath = value;
    }
    

    function setTimeout_1(value) {
        this.timeout = value;
    }
    

    function setUserName_1(value) {
        this.userName = value;
    }
    

    function setPassword_1(value) {
        this.password = value;
    }
    

    function setProxyProtocol_1(value) {
        this.proxyProtocol = value;
    }
    

    function setProxyServer_1(value) {
        this.proxyServer = value;
    }
    

    function setProxyPort_1(value) {
        this.proxyPort = value;
    }
    

    function setProxyPath_1(value) {
        this.proxyPath = value;
    }
    

    function setProxyUserName_1(value) {
        this.proxyUserName = value;
    }
    

    function setProxyPassword_1(value) {
        this.proxyPassword = value;
    }
    

    function setProxyTimeout_1(value) {
        this.proxyTimeout = value;
    }
    

    function setSpecial1_1(value) {
        this.special1 = value;
    }
    

    function setSpecial2_1(value) {
        this.special2 = value;
    }
    

    function setSpecial3_1(value) {
        this.special3 = value;
    }
    

    function setSpecial4_1(value) {
        this.special4 = value;
    }
    

    function setSpecial5_1(value) {
        this.special5 = value;
    }
    

    function setSpecial6_1(value) {
        this.special6 = value;
    }
    

    function setSpecial7_1(value) {
        this.special7 = value;
    }
    

    function setSpecial8_1(value) {
        this.special8 = value;
    }
    

    function setSpecial9_1(value) {
        this.special9 = value;
    }
    

    function setLastModified_1(value) {
        this.lastModified = value;
    }
    

    function setTimeEntered_1(value) {
        this.timeEntered = value;
    }
    

    function toHashMap_0() {
        return this.toHashMap_1(true);
    }
    

    function toHashMap_1(isEncrypted) {
        local paymentGatewayHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        paymentGatewayHashMap.put_2(::EntryData.getInstance_0().ENABLE, this.enable);
        paymentGatewayHashMap.put_2(::jcall(::StoreFrontData.getInstance_0().NAME, "toString_0"), this.storeName);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), this.getName_0());
        paymentGatewayHashMap.put_2(::jcall(::PaymentData.staticGet_METHOD(), "toString_0"), this.paymentMethod);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_MODE(), "toString_0"), this.mode);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_TESTPROTOCOL(), "toString_0"), this.testProtocol);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_TESTSERVER(), "toString_0"), this.testServer);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_TESTPORT(), "toString_0"), this.testPort);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_TESTPATH(), "toString_0"), this.testPath);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SERVERPROTOCOL(), "toString_0"), this.serverProtocol);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SERVER(), "toString_0"), this.server);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SERVERPORT(), "toString_0"), this.serverPort);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SERVERPATH(), "toString_0"), this.serverPath);
        if (isEncrypted) {
            local superCrypt = ::SuperCrypt().jinit_SuperCrypt_1(::PaymentGatewayData.staticGet_CRYPTNUM());
            paymentGatewayHashMap.put_2(::jcall(::UserData.staticGet_USERNAME(), "toString_0"), superCrypt.encrypt_1(this.userName));
            paymentGatewayHashMap.put_2(::jcall(::UserData.staticGet_PASSWORD(), "toString_0"), superCrypt.encrypt_1(this.password));
        } else {
            paymentGatewayHashMap.put_2(::jcall(::UserData.staticGet_USERNAME(), "toString_0"), this.userName);
            paymentGatewayHashMap.put_2(::jcall(::UserData.staticGet_PASSWORD(), "toString_0"), this.password);
        }
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_TIMEOUT(), "toString_0"), this.timeout);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_PROXYPROTOCOL(), "toString_0"), this.proxyProtocol);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_PROXYSERVER(), "toString_0"), this.proxyServer);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_PROXYPORT(), "toString_0"), this.proxyPort);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_PROXYPATH(), "toString_0"), this.proxyPath);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_PROXYUSERNAME(), "toString_0"), this.proxyUserName);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_PROXYPASSWORD(), "toString_0"), this.proxyPassword);
        paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_PROXYTIMEOUT(), "toString_0"), this.proxyTimeout);
        if (isEncrypted) {
            local superCrypt = ::SuperCrypt().jinit_SuperCrypt_1(::PaymentGatewayData.staticGet_CRYPTNUM());
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL1(), "toString_0"), superCrypt.encrypt_1(this.special1));
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL2(), "toString_0"), superCrypt.encrypt_1(this.special2));
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL3(), "toString_0"), superCrypt.encrypt_1(this.special3));
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL4(), "toString_0"), superCrypt.encrypt_1(this.special4));
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL5(), "toString_0"), superCrypt.encrypt_1(this.special5));
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL6(), "toString_0"), superCrypt.encrypt_1(this.special6));
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL7(), "toString_0"), superCrypt.encrypt_1(this.special7));
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL8(), "toString_0"), superCrypt.encrypt_1(this.special8));
        } else {
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL1(), "toString_0"), this.special1);
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL2(), "toString_0"), this.special2);
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL3(), "toString_0"), this.special3);
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL4(), "toString_0"), this.special4);
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL5(), "toString_0"), this.special5);
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL6(), "toString_0"), this.special6);
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL7(), "toString_0"), this.special7);
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL8(), "toString_0"), this.special8);
            paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL9(), "toString_0"), this.special9);
        }
        paymentGatewayHashMap.put_2(::jcall(::EntryData.getInstance_0().LASTMODIFIED, "toString_0"), this.lastModified);
        return paymentGatewayHashMap;
    }
    

    function toVector_0() {
        return this.toVector_1(true);
    }
    

    function toVector_1(isEncrypted) {
        local updateVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        updateVector.add_1(this.enable);
        updateVector.add_1(this.storeName);
        updateVector.add_1(this.getName_0());
        updateVector.add_1(this.paymentMethod);
        updateVector.add_1(this.mode);
        updateVector.add_1(this.testProtocol);
        updateVector.add_1(this.testServer);
        updateVector.add_1(this.testPort);
        updateVector.add_1(this.testPath);
        updateVector.add_1(this.serverProtocol);
        updateVector.add_1(this.server);
        updateVector.add_1(this.serverPort);
        updateVector.add_1(this.serverPath);
        if (isEncrypted) {
            local superCrypt = ::SuperCrypt().jinit_SuperCrypt_1(::PaymentGatewayData.staticGet_CRYPTNUM());
            updateVector.add_1(superCrypt.encrypt_1(this.userName));
            updateVector.add_1(superCrypt.encrypt_1(this.password));
        } else {
            updateVector.add_1(this.userName);
            updateVector.add_1(this.password);
        }
        updateVector.add_1(this.timeout);
        updateVector.add_1(this.proxyProtocol);
        updateVector.add_1(this.proxyServer);
        updateVector.add_1(this.proxyPort);
        updateVector.add_1(this.proxyPath);
        updateVector.add_1(this.proxyUserName);
        updateVector.add_1(this.proxyPassword);
        updateVector.add_1(this.proxyTimeout);
        if (isEncrypted) {
            local superCrypt = ::SuperCrypt().jinit_SuperCrypt_1(::PaymentGatewayData.staticGet_CRYPTNUM());
            updateVector.add_1(superCrypt.encrypt_1(this.special1));
            updateVector.add_1(superCrypt.encrypt_1(this.special2));
            updateVector.add_1(superCrypt.encrypt_1(this.special3));
            updateVector.add_1(superCrypt.encrypt_1(this.special4));
            updateVector.add_1(superCrypt.encrypt_1(this.special5));
            updateVector.add_1(superCrypt.encrypt_1(this.special6));
            updateVector.add_1(superCrypt.encrypt_1(this.special7));
            updateVector.add_1(superCrypt.encrypt_1(this.special8));
            updateVector.add_1(superCrypt.encrypt_1(this.special9));
        } else {
            updateVector.add_1(this.special1);
            updateVector.add_1(this.special2);
            updateVector.add_1(this.special3);
            updateVector.add_1(this.special4);
            updateVector.add_1(this.special5);
            updateVector.add_1(this.special6);
            updateVector.add_1(this.special7);
            updateVector.add_1(this.special8);
            updateVector.add_1(this.special9);
        }
        return updateVector;
    }
    

    function getKey_0() {
        return ::PaymentGatewayPrimaryKey().jinit_PaymentGatewayPrimaryKey_2(this.getStoreName_0(), this.getName_0());
    }
}


