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

::MultipartRequestParamForwardTag <- class(::CustomTagSupport) {
    static jclassname = "MultipartRequestParamForwardTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    page = null;
    command = null;
    paramVector = null;

    function initFields_MultipartRequestParamForwardTag() {
        this.page = null;
        this.command = null;
        this.paramVector = null;
    }

    function jinit_MultipartRequestParamForwardTag_0() {
        ::CustomTagSupport.jinit_CustomTagSupport_0.call(this);
        this.initFields_MultipartRequestParamForwardTag();
        return this;
    }
    

    function setPage_1(page) {
        this.page = page;
    }
    

    function setCommand_1(command) {
        this.command = command;
    }
    

    function setParamVector_1(paramVector) {
        this.paramVector = paramVector;
    }
    

    function doStartTag_0() {
        try {
            local parentTag = this.getParent_0();
            ::ParentInventoryTagHelper.getInstance_0().isValid_2(this, parentTag);
            local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
            hashMap.put_2(::AbTagData.staticGet_PARENT(), parentTag);
            local multipartRequestParamForwardHelper = ::MultipartRequestParamForwardHelper().jinit_MultipartRequestParamForwardHelper_5(parentTag, this.page, this.command, this.paramVector, this.pageContext);
            multipartRequestParamForwardHelper.forward_0();
            return ::Tag.staticGet_SKIP_BODY();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::Tag.staticGet_SKIP_BODY();
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::Tag.staticGet_SKIP_BODY();
            } else {
                throw jcaught0;
            }
        }
    }
}


