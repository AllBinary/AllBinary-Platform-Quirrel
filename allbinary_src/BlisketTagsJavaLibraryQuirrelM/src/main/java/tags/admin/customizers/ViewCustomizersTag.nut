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
// package tags.admin.customizers

::ViewCustomizersTag <- class(::StoreValidationTransformTag) {
    static jclassname = "ViewCustomizersTag";
    static jpackage = "tags.admin.customizers";
    static jinterfaces = " ";

    function initFields_ViewCustomizersTag() {
    }
    

    function jinit_ViewCustomizersTag_0() {
        ::StoreValidationTransformTag.jinit_StoreValidationTransformTag_0.call(this);
        this.initFields_ViewCustomizersTag();
        return this;
    }
    

    function doStartTag_0() {
        try {
            this.setName_1("Add Validation Customizers View");
            this.setObjectFile_1("views.admin.customizers.CustomizersValidationView");
            return ::StoreValidationTransformTag.doStartTag_0.call(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::ViewCustomizersTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}


