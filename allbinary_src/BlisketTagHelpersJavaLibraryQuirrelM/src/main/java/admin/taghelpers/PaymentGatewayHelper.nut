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
// package admin.taghelpers

::PaymentGatewayHelper <- class(::BasicTable) {
    static jclassname = "PaymentGatewayHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    weblisketSession = null;
    httpServletRequest = null;
    portion = null;

    function initFields_PaymentGatewayHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.weblisketSession = null;
        this.httpServletRequest = null;
        this.portion = null;
    }
    

    function jinit_PaymentGatewayHelper_2(hashMap, pageContext) {
        ::BasicTable.jinit_BasicTable_0.call(this);
        this.initFields_PaymentGatewayHelper();
        try {
            this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
            this.httpServletRequest = pageContext.getRequest_0();
            this.portion = ::Portion().jinit_Portion_1(hashMap);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENTERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function insert_0() {
        try {
            local paymentGatewayInterface = ::PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(this.httpServletRequest);
            paymentGatewayInterface.setStoreName_1(this.weblisketSession.getStoreName_0());
            ::PaymentGatewayEntityFactory.getInstance_0().add_1(paymentGatewayInterface);
            local success = "Successfully Added New Payment Gateway";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "insert()");
            }
            return (success + "<br/>");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to add";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return ((((error_ + "<br>") + "Exception: ") + ::jstr(e)) + "<br>");
            } else {
                throw jcaught1;
            }
        }
    }
    

    function update_0() {
        try {
            local paymentGatewayInterface = ::PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(this.httpServletRequest);
            paymentGatewayInterface.setStoreName_1(this.weblisketSession.getStoreName_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Gateway Name: ");
                stringBuffer.append_1(::jcall(paymentGatewayInterface, "getName_0"));
                stringBuffer.append_1(" HashMap=");
                stringBuffer.append_1(::jcall(paymentGatewayInterface.toHashMap_1(true), "toString_0"));
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "update()");
            }
            ::PaymentGatewayEntityFactory.getInstance_0().update_1(paymentGatewayInterface);
            local success = "Successfully Updated Payment Gateway information";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "update()");
            }
            return (success + "<br/>");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to update payment gateway information";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return ((((error_ + "<br/>") + "Exception: ") + ::jstr(e)) + "<br/>");
            } else {
                throw jcaught2;
            }
        }
    }
    

    function delete_0() {
        try {
            local paymentGatewayInterface = ::PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(this.httpServletRequest);
            paymentGatewayInterface.setStoreName_1(this.weblisketSession.getStoreName_0());
            local storeName = paymentGatewayInterface.getStoreName_0();
            local gatewayName = ::jcall(paymentGatewayInterface, "getName_0");
            ::PaymentGatewayEntityFactory.getInstance_0().remove_2(storeName, ::BasicPaymentTypeUtil.getInstance_0().get_1(gatewayName));
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Successfully Removed payment gateway where store name=");
            stringBuffer.append_1(storeName);
            stringBuffer.append_1(" and gateway name=");
            stringBuffer.append_1(gatewayName);
            local success = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "delete()");
            }
            return (success + "<br/>");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to remove payment gateway from table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "remove()", e);
            }
            return ((((error_ + "<br/>") + "Exception: ") + ::jstr(e)) + "<br>");
            } else {
                throw jcaught3;
            }
        }
    }
    

    function drop_0() {
        try {
            local success = ::PaymentGatewayEntityFactory.getInstance_0().dropTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, this.commonStrings.DROP);
            }
            return success;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            local error_ = "Failed to drop payment transaction result table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error_;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function create_0() {
        try {
            local success = ::PaymentGatewayEntityFactory.getInstance_0().createTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "create()");
            }
            return success;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            local error_ = "Failed to create payment transaction result table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error_;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function restore_0() {
        try {
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().restoreTable_2(::PaymentGatewayEntityFactory.getInstance_0(), this.portion);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "restore()");
            }
            return result;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            local error_ = "Failed to restore backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error_;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function backup_0() {
        try {
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().backupTable_1(::PaymentGatewayEntityFactory.getInstance_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "backup()");
            }
            return result;
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            local error_ = "Failed to make backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error_;
            } else {
                throw jcaught7;
            }
        }
    }
}


