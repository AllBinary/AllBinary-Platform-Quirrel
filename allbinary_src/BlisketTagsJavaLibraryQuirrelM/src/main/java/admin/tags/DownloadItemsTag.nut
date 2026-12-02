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

::DownloadItemsTag <- class(::TableTag) {
    static jclassname = "DownloadItemsTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";

    function initFields_DownloadItemsTag() {
    }
    

    function jinit_DownloadItemsTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_DownloadItemsTag();
        this.setTagHelperFactory_1(::DownloadItemsHelperFactory().jinit_DownloadItemsHelperFactory_0());
        this.setTagRequestHelperFactory_1(::DownloadItemsRequestHelperFactory().jinit_DownloadItemsRequestHelperFactory_0());
        return this;
    }
    

    function doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != null)) {
                    if (((((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_BACKUP()) != 0) && (::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_RESTORE()) != 0)) && (::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.CREATE) != 0)) && (::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DROP) != 0))) {
                        local parentTag = this.getParent_0();
                        ::ParentInventoryTagHelper.getInstance_0().isValid_2(this, parentTag);
                        this.getPropertiesHashMap_0().put_2(::AbTagData.staticGet_PARENT(), parentTag);
                    }
                    return ::TableTag.doStartTag_0.call(this);
                }
            }
            return ::jinheritedstatic(::DownloadItemsTag, "SKIP_BODY");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::DownloadItemsTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}


