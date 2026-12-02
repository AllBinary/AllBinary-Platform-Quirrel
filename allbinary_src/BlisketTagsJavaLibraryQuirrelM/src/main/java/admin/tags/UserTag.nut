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

::UserTag <- class(::TableTag) {
    static jclassname = "UserTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    role = null;
    enable = null;

    function initFields_UserTag() {
        this.role = null;
        this.enable = null;
    }
    

    function jinit_UserTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_UserTag();
        this.setTagHelperFactory_1(::UserHelperFactory().jinit_UserHelperFactory_0());
        this.setTagRequestHelperFactory_1(::UserHelperFactory().jinit_UserHelperFactory_0());
        return this;
    }
    

    function setRole_1(value) {
        this.role = value;
        this.getPropertiesHashMap_0().put_2(::UserRoleData.staticGet_NAME(), this.role);
    }
    

    function setEnable_1(value) {
        this.enable = value;
        this.getPropertiesHashMap_0().put_2(::EntryData.getInstance_0().ENABLE, this.enable);
    }
    

    function doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                return ::TableTag.doStartTag_0.call(this);
            }
            return ::jinheritedstatic(::UserTag, "SKIP_BODY");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::UserTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}


