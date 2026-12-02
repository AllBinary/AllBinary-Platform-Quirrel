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
// package tags

::ModifyTag <- class(::HelperTag) {
    static jclassname = "ModifyTag";
    static jpackage = "tags";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_ModifyTag() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_ModifyTag_1(tagHelperFactoryInterface) {
        ::HelperTag.jinit_HelperTag_1.call(this, tagHelperFactoryInterface);
        this.initFields_ModifyTag();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function insert_0() {
        try {
            local helperClass = ::jgetclass(this.getHelper_0());
            local method = helperClass.getMethod_2("insert", null);
            local result = method.invoke_2(this.getHelper_0(), null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to insert";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function delete_0() {
        try {
            local helperClass = ::jgetclass(this.getHelper_0());
            local method = helperClass.getMethod_2(this.commonStrings.delete_, null);
            local result = method.invoke_2(this.getHelper_0(), null);
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to delete";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function update_0() {
        try {
            local helperClass = ::jgetclass(this.getHelper_0());
            local method = helperClass.getMethod_2("update", null);
            local result = method.invoke_2(this.getHelper_0(), null);
            return result;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to update";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                local request = this.pageContext.getRequest_0();
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Command: ");
                stringBuffer.append_1(this.getCommand_0());
                stringBuffer.append_1(" Request URI: ");
                stringBuffer.append_1(request.getRequestURI_0());
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.tagStrings.DO_START_TAG);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            }
            if ((this.getCommand_0() != null)) {
                this.setHelper_0();
                local commonStrings = ::CommonStrings.getInstance_0();
                if ((::jcall(this.getCommand_0(), "compareTo_1", commonStrings.INSERT) == 0)) {
                    local output = this.insert_0();
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                        this.pageContext.getOut_0().print_1((output + "<br />"));
                    }
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", commonStrings.DELETE) == 0)) {
                    local output = this.delete_0();
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                        this.pageContext.getOut_0().print_1((output + "<br />"));
                    }
                } else if ((::jcall(this.getCommand_0(), "compareTo_1", commonStrings.UPDATE) == 0)) {
                    local output = this.update_0();
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                        this.pageContext.getOut_0().print_1((output + "<br />"));
                    }
                }
            }
            return this.EVAL_BODY_INCLUDE;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "LicensingException")) {
                local e = jcaught3;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::ModifyTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::ModifyTag, "SKIP_BODY");
            } else {
                throw jcaught3;
            }
        }
    }
}


