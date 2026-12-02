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
// package views.admin.customizers

::CustomizersView <- class(::HttpStoreComponentView) {
    static jclassname = "CustomizersView";
    static jpackage = "views.admin.customizers";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;
    customizersVector = null;

    function initFields_CustomizersView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_CustomizersView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_CustomizersView();
        this.customizersVector = ::TransformInfoEntityBuilder.getInstance_0().getNames_1(this.getWeblisketSession_0().getStoreName_0());
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local node = document.createElement_1(::TransformTemplateCustomizersData.staticGet_NAME());
            local unsortedCustomizerViewVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local size = this.customizersVector.size_0();
            for (local index = 0; (index < size); index++) {
                local viewName = this.customizersVector.get_1(index);
                if (((((::jcall(viewName, "indexOf_1", ::CustomizerTransformInfoData.staticGet_NAME()) > 0) && (::jcall(viewName, "indexOf_1", ::GLOBALS2.staticGet_EDIT()) > 0)) && (::jcall(viewName, "indexOf_1", ::BodyData.getInstance_0().VIEWNAMEKEY) > 0)) && (::jcall(viewName, "indexOf_1", ::TitleData.getInstance_0().VIEWNAMEKEY) > 0))) {
                    unsortedCustomizerViewVector.add_1(viewName);
                }
            }
            local objectArray = unsortedCustomizerViewVector.toArray_0();
            ::Arrays.sort_2(objectArray, ::StringComparator().jinit_StringComparator_0());
            for (local index = 0; (index < objectArray.len()); index++) {
                local viewName = objectArray[index];
                local viewNameNode = ::ModDomHelper.createNameValueNodes_4(document, ::TransformTemplateCustomizerData.staticGet_NAME(), viewName, ::TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(viewName, this.getWeblisketSession_0().getStoreName_0()));
                node.appendChild_1(viewNameNode);
            }
            return node;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


