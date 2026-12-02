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

::WorkFlowRequestHelper <- class(::ModifyTable) {
    static jclassname = "WorkFlowRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    abeClientInformation = null;
    workFlowInterface = null;

    function initFields_WorkFlowRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
    }
    

    function jinit_WorkFlowRequestHelper_2(hashMap, pageContext) {
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_WorkFlowRequestHelper();
        this.workFlowInterface = ::NewWorkFlowFactory.getInstance_0().getInstance_3(this.abeClientInformation, hashMap, pageContext);
        return this;
    }
    

    function delete_0() {
        try {
            local stringUtil = ::StringUtil.getInstance_0();
            ::WorkFlowEntityFactory.getInstance_0().create2_0().delete_2(::jcall(this.workFlowInterface, "getName_0"), stringUtil.EMPTY_STRING);
            local success = (((("Successfully Removed the workflow with " + ::WorkFlowData.getInstance_0().NAME) + "= ") + ::jcall(this.workFlowInterface, "getName_0")) + " from ");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "delete()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            try {
                local error_ = (((("Failed to remove workflow with " + ::WorkFlowData.getInstance_0().NAME) + "= ") + ::jcall(this.workFlowInterface, "getName_0")) + " from ");
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                    this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e);
                }
                throw ::Exception().jinit_Exception_1(e);
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e2 = jcaught1;
                local error_ = "Failed to get data from workflowinterface to set error string";
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                    this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e2);
                }
                return error_;
                } else {
                    throw jcaught1;
                }
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function insert_0() {
        try {
            local success = "New User Successfully added to the Users Table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "add()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to add User";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function update_0() {
        try {
            local success = "Updated WorkFlow Successfully";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "update()");
            }
            return success;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to update WorkFlow";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught3;
            }
        }
    }
}


