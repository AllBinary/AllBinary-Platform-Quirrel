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
// package views

::CustomUriTransformView <- class(::JObject) {
    static jclassname = "CustomUriTransformView";
    static jpackage = "views";
    static jinterfaces = " TransformInterface ";
    logUtil = null;
    commonStrings = null;
    abeClientInformation = null;
    transformInfoInterface = null;
    transformDocumentInterface = null;
    NO_TYPE = 0;

    function initFields_CustomUriTransformView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        this.transformInfoInterface = null;
        this.transformDocumentInterface = null;
        this.NO_TYPE = 0;
    }
    

    function jinit_CustomUriTransformView_1(transformInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomUriTransformView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setTransformInfoInterface_1(transformInfoInterface);
        this.setTransformDocumentInterface_1(::TransformDocumentFactory.getInstance_0());
        return this;
    }
    

    function getTypeId_0() {
        return this.NO_TYPE;
    }
    

    function getTransformInfoInterface_0() {
        return this.transformInfoInterface;
    }
    

    function setTransformInfoInterface_1(transformInfoInterface) {
        this.transformInfoInterface = transformInfoInterface;
    }
    

    function getTransformDocumentInterface_0() {
        return this.transformDocumentInterface;
    }
    

    function setTransformDocumentInterface_1(transformDocumentInterface) {
        this.transformDocumentInterface = transformDocumentInterface;
    }
    

    function toXmlDoc_0() {
        return this.transformDocumentInterface.getDoc_0();
    }
    

    function getDoc_0() {
        local document = this.getTransformInfoInterface_0().getDataDocument_0();
        local dataNode = this.getTransformDocumentInterface_0().getDoc_0().importNode_2(document.getFirstChild_0(), true);
        if ((dataNode != null)) {
            this.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1(dataNode);
        }
        return this.getTransformDocumentInterface_0().getDoc_0();
    }
    

    function view_0() {
        try {
            local success = ::XmlDocumentHelper.toString_1(this.getDoc_0());
            local result = ::TransformInfoCustomUriTransformer().jinit_TransformInfoCustomUriTransformer_2(this.abeClientInformation, this.getTransformInfoInterface_0()).translate_1(success);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


