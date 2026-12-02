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
// package views.compound

::CompoundComponentView <- class(::HttpStoreComponentView) {
    static jclassname = "CompoundComponentView";
    static jpackage = "views.compound";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_CompoundComponentView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_CompoundComponentView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_CompoundComponentView();
        return this;
    }
    

    function view_0() {
        try {
            local success = ::XmlDocumentHelper.toString_1(this.getDoc_0());
            local result = ::CompoundTransform().jinit_CompoundTransform_1(this.getTransformInfoInterface_0()).translate_1(success);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


