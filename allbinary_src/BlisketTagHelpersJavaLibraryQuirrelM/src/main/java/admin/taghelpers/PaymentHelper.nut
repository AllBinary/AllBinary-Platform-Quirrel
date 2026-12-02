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

::PaymentHelper <- class(::Table) {
    static jclassname = "PaymentHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    weblisketSession = null;
    request = null;
    value = null;
    portion = null;

    function initFields_PaymentHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        this.value = null;
        ;
    }
    

    function jinit_PaymentHelper_2(hashMap, pageContext) {
        ::Table.jinit_Table_0.call(this);
        this.initFields_PaymentHelper();
        this.request = pageContext.getRequest_0();
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        this.portion = ::Portion().jinit_Portion_1(hashMap);
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.value = this.request.getParameter_1("VALUE");
    }
    

    function insert_0() {
        try {
            local success = "Successfully Added Payment";
            local paymentEntity = ::PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0();
            local paymentInterface = ::PaymentFactory.getInstance_1(this.request);
            paymentEntity.add_2(this.weblisketSession.getUserName_0(), paymentInterface);
            paymentEntity.setDefault_2(this.weblisketSession.getUserName_0(), paymentEntity.getLastId_1(this.weblisketSession.getUserName_0()));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "addPayment()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to add Payment";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "addPayment()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function select_0() {
        try {
            local success = "Successfully Selected Payment";
            local paymentEntity = ::PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0();
            paymentEntity.setDefault_2(this.weblisketSession.getUserName_0(), this.value);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "selectPayment()");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to select Payment";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "selectPayment()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function delete_0() {
        try {
            local success = "Successfully Removed Payment";
            local paymentEntity = ::PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0();
            paymentEntity.remove_2(this.weblisketSession.getUserName_0(), this.value);
            local paymentInterface = paymentEntity.getDefault_1(this.weblisketSession.getUserName_0());
            if ((paymentInterface == null)) {
                paymentEntity.setDefault_2(this.weblisketSession.getUserName_0(), paymentEntity.getLastId_1(this.weblisketSession.getUserName_0()));
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "removePayment()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to remove Payment";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "removePayment()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function drop_0() {
        try {
            local paymentEntity = ::PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0();
            local success = paymentEntity.dropTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, this.commonStrings.DROP);
            }
            return success;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to drop Admin table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error_;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function create_0() {
        try {
            local paymentEntity = ::PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0();
            local success = paymentEntity.createTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "create()");
            }
            return success;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            local error_ = "Failed to create user table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error_;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function restore_0() {
        try {
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().restoreTable_2(::PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0(), this.portion);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "restore()");
            }
            return result;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            local error_ = "Failed to restore backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error_;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function backup_0() {
        try {
            local success = "Backup Successful";
            local result = ::AbSqlTableUtil.getInstance_0().backupTable_1(::PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "backup()");
            }
            return result;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            local error_ = "Failed to make backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error_;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function update_0() {
        return this.commonStrings.NOT_IMPLEMENTED;
    }
}


