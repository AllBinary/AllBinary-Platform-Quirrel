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

::MultipartRequestParamForwardHelper <- class(::JObject) {
    static jclassname = "MultipartRequestParamForwardHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    pageContext = null;
    requestMapInterface = null;
    page = null;
    command = null;
    paramVector = null;

    function initFields_MultipartRequestParamForwardHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_MultipartRequestParamForwardHelper_5(parentHelperTag, page, command, paramVector, pageContext) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MultipartRequestParamForwardHelper();
        this.pageContext = pageContext;
        this.page = page;
        this.command = command;
        this.paramVector = paramVector;
        this.requestMapInterface = ::InventoryItemViewParentTagHelper.getInstance_0().getRequestMapInterface_1(parentHelperTag);
        return this;
    }
    

    function forward_0() {
        try {
            if (this.shouldForward_0()) {
                local params = this.getParams_0();
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1(this.page);
                stringBuffer.append_1(params);
                this.pageContext.forward_1(::jcall(stringBuffer, "toString_0"));
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "forward()", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getParams_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local AMP = commonSeps.AMPERSAND;
        local QUESTION = commonSeps.QUESTION;
        local EQUALS = commonSeps.EQUALS;
        local hashMap = this.requestMapInterface.getRequestHashMap_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local size = this.paramVector.size_0();
        for (local index = 0; (index < size); index++) {
            local key = this.paramVector.get_1(index);
            local value = hashMap.get_1(key);
            if ((index != 0)) {
                stringBuffer.append_1(AMP);
            } else {
                stringBuffer.append_1(QUESTION);
            }
            stringBuffer.append_1(key);
            stringBuffer.append_1(EQUALS);
            stringBuffer.append_1(value);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function shouldForward_0() {
        local hashMap = this.requestMapInterface.getRequestHashMap_0();
        local requestCommand = hashMap.get_1(::GLOBALS2.staticGet_ADMINCOMMAND());
        if ((::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.command) || ((!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", requestCommand) && (::jcall(this.command, "compareTo_1", requestCommand) == 0))))) {
            return true;
        }
        return false;
    }
}


