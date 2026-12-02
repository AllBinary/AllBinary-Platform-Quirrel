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

::InventoryTag <- class(::TableTag) {
    static jclassname = "InventoryTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    storeName = null;

    function initFields_InventoryTag() {
        this.storeName = null;
    }
    

    function jinit_InventoryTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_InventoryTag();
        this.setTagHelperFactory_1(::InventoryHelperFactory().jinit_InventoryHelperFactory_0());
        this.setTagRequestHelperFactory_1(::InventoryRequestHelperFactory().jinit_InventoryRequestHelperFactory_0());
        return this;
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
    }
    

    function doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != null)) {
                    if (((((::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_BACKUP()) != 0) && (::jcall(this.getCommand_0(), "compareTo_1", ::GLOBALS2.staticGet_RESTORE()) != 0)) && (::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.CREATE) != 0)) && (::jcall(this.getCommand_0(), "compareTo_1", this.commonStrings.DROP) != 0))) {
                        local parentTag = this.getParent_0();
                        ::ParentInventoryTagHelper.getInstance_0().isValid_2(this, parentTag);
                        this.getPropertiesHashMap_0().put_2(::AbTagData.staticGet_PARENT(), parentTag);
                        this.getPropertiesHashMap_0().put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
                    }
                    return ::TableTag.doStartTag_0.call(this);
                }
            }
            return ::jinheritedstatic(::InventoryTag, "SKIP_BODY");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::InventoryTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}


