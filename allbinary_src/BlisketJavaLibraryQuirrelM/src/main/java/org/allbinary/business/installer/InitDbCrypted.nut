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
// package org.allbinary.business.installer

//Warning you must have sql root access
::InitDbCrypted <- class(::AbDatabaseManagement) {
    static jclassname = "InitDbCrypted";
    static jpackage = "org.allbinary.business.installer";
    static jinterfaces = " ";
    logUtil = null;
    userDbInitInfo = null;
    inventoryDbInitInfo = null;
    historyDbInitInfo = null;
    staticpagesDbInitInfo = null;
    logDbInitInfo = null;
    SQL_FILE = null;

    function initFields_InitDbCrypted() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.userDbInitInfo = null;
        this.inventoryDbInitInfo = null;
        this.historyDbInitInfo = null;
        this.staticpagesDbInitInfo = null;
        this.logDbInitInfo = null;
        this.SQL_FILE = "initWeblisket.sql";
    }
    

    function jinit_InitDbCrypted_1(databaseConnectionInfoInterface) {
        ::AbDatabaseManagement.jinit_AbDatabaseManagement_1.call(this, databaseConnectionInfoInterface);
        this.initFields_InitDbCrypted();
        return this;
    }
    

    function addUsers_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.METHOD_ADD_USERS);
            this.userDbInitInfo = ::UserDbInitInfo().jinit_UserDbInitInfo_0();
            this.inventoryDbInitInfo = ::InventoryDbInitInfo().jinit_InventoryDbInitInfo_0();
            this.historyDbInitInfo = ::HistoryDbInitInfo().jinit_HistoryDbInitInfo_0();
            this.staticpagesDbInitInfo = ::StaticPagesDbInitInfo().jinit_StaticPagesDbInitInfo_0();
            this.logDbInitInfo = ::LogDbInitInfo().jinit_LogDbInitInfo_0();
            local CUSTOMERDB = ::jcall(this.userDbInitInfo, "getName_0");
            local CUSTOMERDBUSER = this.userDbInitInfo.getUserName_0();
            local CUSTOMERDBPASSWORD = this.userDbInitInfo.getPassword_0();
            if (!this.addDbUser_3(CUSTOMERDB, CUSTOMERDBUSER, CUSTOMERDBPASSWORD)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_USER) + CUSTOMERDBUSER), this, this.METHOD_ADD_USERS);
                return false;
            }
            local INVENTORYDB = ::jcall(this.inventoryDbInitInfo, "getName_0");
            local INVENTORYDBUSER = this.inventoryDbInitInfo.getUserName_0();
            local INVENTORYDBPASSWORD = this.inventoryDbInitInfo.getPassword_0();
            if (!this.addDbUser_3(INVENTORYDB, INVENTORYDBUSER, INVENTORYDBPASSWORD)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_USER) + INVENTORYDBUSER), this, this.METHOD_ADD_USERS);
                return false;
            }
            local HISTORYDB = ::jcall(this.historyDbInitInfo, "getName_0");
            local HISTORYDBUSER = this.historyDbInitInfo.getUserName_0();
            local HISTORYDBPASSWORD = this.historyDbInitInfo.getPassword_0();
            if (!this.addDbUser_3(HISTORYDB, HISTORYDBUSER, HISTORYDBPASSWORD)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_USER) + HISTORYDBUSER), this, this.METHOD_ADD_USERS);
                return false;
            }
            local STATICPAGESDB = ::jcall(this.staticpagesDbInitInfo, "getName_0");
            local STATICPAGESDBUSER = this.staticpagesDbInitInfo.getUserName_0();
            local STATICPAGESDBPASSWORD = this.staticpagesDbInitInfo.getPassword_0();
            if (!this.addDbUser_3(STATICPAGESDB, STATICPAGESDBUSER, STATICPAGESDBPASSWORD)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_USER) + STATICPAGESDBUSER), this, this.METHOD_ADD_USERS);
                return false;
            }
            local LOGDB = ::jcall(this.logDbInitInfo, "getName_0");
            local LOGDBUSER = this.logDbInitInfo.getUserName_0();
            local LOGDBPASSWORD = this.logDbInitInfo.getPassword_0();
            if (!this.addDbUser_3(LOGDB, LOGDBUSER, LOGDBPASSWORD)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_USER) + LOGDBUSER), this, this.METHOD_ADD_USERS);
                return false;
            }
            this.logUtil.putF_3(this.commonStrings.END, this, this.METHOD_ADD_USERS);
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_USERS, e);
            return true;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addDatabases_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.METHOD_ADD_DATABASES);
            this.userDbInitInfo = ::UserDbInitInfo().jinit_UserDbInitInfo_0();
            this.inventoryDbInitInfo = ::InventoryDbInitInfo().jinit_InventoryDbInitInfo_0();
            this.historyDbInitInfo = ::HistoryDbInitInfo().jinit_HistoryDbInitInfo_0();
            this.staticpagesDbInitInfo = ::StaticPagesDbInitInfo().jinit_StaticPagesDbInitInfo_0();
            this.logDbInitInfo = ::LogDbInitInfo().jinit_LogDbInitInfo_0();
            local CUSTOMERDB = ::jcall(this.userDbInitInfo, "getName_0");
            if (!this.addDb_1(CUSTOMERDB)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_DATABASE) + CUSTOMERDB), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            local INVENTORYDB = ::jcall(this.inventoryDbInitInfo, "getName_0");
            if (!this.addDb_1(INVENTORYDB)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_DATABASE) + INVENTORYDB), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            local HISTORYDB = ::jcall(this.historyDbInitInfo, "getName_0");
            if (!this.addDb_1(HISTORYDB)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_DATABASE) + HISTORYDB), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            local STATICPAGESDB = ::jcall(this.staticpagesDbInitInfo, "getName_0");
            if (!this.addDb_1(STATICPAGESDB)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_DATABASE) + STATICPAGESDB), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            local LOGDB = ::jcall(this.logDbInitInfo, "getName_0");
            if (!this.addDb_1(LOGDB)) {
                this.logUtil.putF_3((::jstr(this.UNABLE_TO_CREATE_DATABASE) + LOGDB), this, this.METHOD_ADD_DATABASES);
                return false;
            }
            local file = ::FileFactory.getInstance_0().getInstance_1(this.SQL_FILE);
            file.createNewFile_0();
            local idOutData = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(file);
            idOutData.writeBytes_1(::jcall(this.sqlCommandLog, "toString_0"));
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_DATABASES, e);
            return true;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function addTables_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            this.logUtil.putF_3(this.commonStrings.START, this, this.METHOD_ADD_TABLES);
            stringBuffer.append_1(::UserEntityFactory.getInstance_0().createTable_0());
            stringBuffer.append_1(::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().createTable_0());
            stringBuffer.append_1(::BillingAddressesEntityFactory.getInstance_0().getInstance_1(this.stringUtil.EMPTY_STRING).createTable_0());
            stringBuffer.append_1(::ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.stringUtil.EMPTY_STRING).createTable_0());
            stringBuffer.append_1(::PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0().createTable_0());
            stringBuffer.append_1(::QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().createTable_0());
            stringBuffer.append_1(::OrderHistoryEntityFactory.getInstance_0().createTable_0());
            stringBuffer.append_1(::OrderItemsEntityFactory.getInstance_0().createTable_0());
            stringBuffer.append_1(::TransactionEntityFactory.getInstance_0().getTransactionEntityInstance_0().createTable_0());
            stringBuffer.append_1(::TransactionResultEntityFactory.getInstance_0().getTransactionResultEntityInstance_0().createTable_0());
            stringBuffer.append_1(::PaymentGatewayEntityFactory.getInstance_0().createTable_0());
            stringBuffer.append_1(::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().createTable_0());
            stringBuffer.append_1(::InitInfoEntity().jinit_InitInfoEntity_0().createTable_0());
            stringBuffer.append_1(::LogTableEntityFactory.getInstance_0().getLogTableEntityInstance_0().createTable_0());
            stringBuffer.append_1(::StaticPagesEntityFactory.getInstance_0().getStaticPagesEntityInstance_0().createTable_0());
            stringBuffer.append_1(::TransformInfoEntityBuilder.getInstance_0().createTable_0());
            this.logUtil.putF_3((::jstr(this.ADD_TABLES_RESULTS_LABEL) + ::jcall(stringBuffer, "toString_0")), this, this.METHOD_ADD_TABLES);
            return true;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_TABLES, e);
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
}


