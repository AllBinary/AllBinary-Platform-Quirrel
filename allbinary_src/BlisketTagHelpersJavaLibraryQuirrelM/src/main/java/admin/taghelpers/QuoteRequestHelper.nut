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

//TWB - Am I missing the correct Quote Request? Probably not
::QuoteRequestHelper <- class(::ModifyTable) {
    static jclassname = "QuoteRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    weblisketSession = null;
    storeFrontInterface = null;
    quoteRequest = null;

    function initFields_QuoteRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.storeFrontInterface = null;
        ;
    }
    

    function jinit_QuoteRequestHelper_2(hashMap, pageContext) {
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_QuoteRequestHelper();
        local request = pageContext.getRequest_0();
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        this.quoteRequest = ::QuoteRequest().jinit_QuoteRequest_2(this.weblisketSession.getUserName_0(), request);
        local storeName = hashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        if ((storeName != null)) {
            this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        }
        return this;
    }
    

    function isValid_0() {
        return this.quoteRequest.isValid_0();
    }
    

    function validationInfo_0() {
        return this.quoteRequest.validationInfo_0();
    }
    

    function insert_0() {
        try {
            local values = this.quoteRequest.toVector_0();
            ::QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().insert_1(values);
            local success = "New QuoteRequest Successfully added to the QuoteRequest Table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "add()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to add QuoteRequest";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function update_0() {
        try {
            local values = this.quoteRequest.toHashMap_0();
            ::QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().update_2(this.quoteRequest.getUserName_0(), values);
            local success = "New QuoteRequest Successfully updated";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "update()");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to update QuoteRequest";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function delete_0() {
        return this.commonStrings.NOT_IMPLEMENTED;
    }
}


