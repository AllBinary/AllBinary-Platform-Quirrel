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
// package admin.tags

::TableTag <- class(::PropertiesTag) {
    static jclassname = "TableTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    enabled = null;
    tagHelperFactoryInterface = null;
    tagRequestHelperFactoryInterface = null;
    requestObject = null;
    current = null;
    total = null;

    function initFields_TableTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.enabled = null;
        this.tagHelperFactoryInterface = null;
        this.tagRequestHelperFactoryInterface = null;
        this.requestObject = null;
        this.current = null;
        this.total = null;
    }
    

    function jinit_TableTag_0() {
        ::PropertiesTag.jinit_PropertiesTag_0.call(this);
        this.initFields_TableTag();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function setIsSelected_1(enabled) {
        this.enabled = enabled;
    }
    

    function isEnabled_0() {
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.enabled)) {
            if ((::BooleanUtil.getInstance_0().getFromString_1(this.enabled) || (::jcall(this.enabled, "compareTo_1", "on") == 0))) {
                return true;
            }
        }
        return false;
    }
    

    function setTagHelperFactory_1(tagHelperFactoryInterface) {
        this.tagHelperFactoryInterface = tagHelperFactoryInterface;
    }
    

    function getTagHelperFactoryInterface_0() {
        return this.tagHelperFactoryInterface;
    }
    

    function setTagRequestHelperFactory_1(tagHelperFactoryInterface) {
        this.tagRequestHelperFactoryInterface = tagHelperFactoryInterface;
    }
    

    function getTagRequestHelperFactoryInterface_0() {
        return this.tagRequestHelperFactoryInterface;
    }
    

    function setCurrent_1(current) {
        this.current = current;
    }
    

    function getCurrent_0() {
        return this.current;
    }
    

    function setTotal_1(total) {
        this.total = total;
    }
    

    function getTotal_0() {
        return this.total;
    }
    

    function drop_0() {
        try {
            local anyType = this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("drop", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to drop table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function create_0() {
        try {
            local anyType = this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("create", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to create table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function restore_0() {
        try {
            local anyType = this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("restore", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to restore backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function backup_0() {
        try {
            local anyType = this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("backup", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to make backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error_;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function insert_0() {
        try {
            local helperClass = ::jgetclass(this.requestObject);
            local method = helperClass.getMethod_2("insert", null);
            local result = method.invoke_2(this.requestObject, null);
            return result;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            local error_ = "Failed to insert";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error_;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function delete_0() {
        try {
            local helperClass = ::jgetclass(this.requestObject);
            local method = helperClass.getMethod_2(this.commonStrings.delete_, null);
            local result = method.invoke_2(this.requestObject, null);
            return result;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            local error_ = "Failed to delete";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error_;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function update_0() {
        try {
            local helperClass = ::jgetclass(this.requestObject);
            local method = helperClass.getMethod_2("update", null);
            local result = method.invoke_2(this.requestObject, null);
            return result;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            local error_ = "Failed to update";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                local request = this.pageContext.getRequest_0();
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("TableTag Helper: ");
                stringBuffer.append_1(::jcall(::jgetclass(this.getTagHelperFactoryInterface_0()), "getName_0"));
                stringBuffer.append_1(" Request URI: ");
                stringBuffer.append_1(request.getRequestURI_0());
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.tagStrings.DO_START_TAG);
            }
            if ((this.getTagRequestHelperFactoryInterface_0() != null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                    this.logUtil.putF_3(("TableTag RequestHelper: " + ::jcall(::jgetclass(this.getTagRequestHelperFactoryInterface_0()), "getName_0")), this, this.tagStrings.DO_START_TAG);
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                    this.logUtil.putF_3("TableTag RequestHelper: null", this, this.tagStrings.DO_START_TAG);
                }
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3(("TableTag this.getCommand(): " + ::jstr(this.getCommand_0())), this, this.tagStrings.DO_START_TAG);
            }
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != null)) {
                    if ((((((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.INSERT) == 0) || (::jcall(this.getCommand_0(), "compareTo_1", ::SqlStrings.getInstance_0().INSERT_INTO) == 0)) || (::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DELETE) == 0)) || (::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.UPDATE) == 0)) || (::jcall(this.getCommand_0(), "compareTo_1", ::SqlStrings.getInstance_0().UPDATE) == 0))) {
                        this.requestObject = this.getTagRequestHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
                    }
                    if (((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.INSERT) == 0) || (::jcall(this.getCommand_0(), "compareTo_1", ::SqlStrings.getInstance_0().INSERT_INTO) == 0))) {
                        this.insert_0();
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DELETE) == 0)) {
                        this.delete_0();
                    } else if (((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.UPDATE) == 0) || (::jcall(this.getCommand_0(), "compareTo_1", ::SqlStrings.getInstance_0().UPDATE) == 0))) {
                        this.update_0();
                    }
                    if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_BACKUP()) == 0)) {
                        local output = this.backup_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1((output + "<br />"));
                        }
                        return ::jinheritedstatic(::TableTag, "SKIP_BODY");
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_RESTORE()) == 0)) {
                        this.getPropertiesHashMap_0().put_2("current", this.getCurrent_0());
                        this.getPropertiesHashMap_0().put_2("total", this.getTotal_0());
                        local output = this.restore_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1((output + "<br />"));
                        }
                        return ::jinheritedstatic(::TableTag, "SKIP_BODY");
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DROP) == 0)) {
                        local output = this.drop_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1((output + "<br />"));
                        }
                        return ::jinheritedstatic(::TableTag, "SKIP_BODY");
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.CREATE) == 0)) {
                        local output = this.create_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1((output + "<br />"));
                        }
                        return ::jinheritedstatic(::TableTag, "SKIP_BODY");
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.INSERT) == 0)) {
                        local output = this.insert_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1((output + "<br />"));
                        }
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DELETE) == 0)) {
                        local output = this.delete_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1((output + "<br />"));
                        }
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.UPDATE) == 0)) {
                        local output = this.update_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1((output + "<br />"));
                        }
                    }
                }
            }
            return ::jinheritedstatic(::TableTag, "EVAL_BODY_INCLUDE");
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "LicensingException")) {
                local e = jcaught7;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::TableTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::TableTag, "SKIP_BODY");
            } else {
                throw jcaught7;
            }
        }
    }
}


