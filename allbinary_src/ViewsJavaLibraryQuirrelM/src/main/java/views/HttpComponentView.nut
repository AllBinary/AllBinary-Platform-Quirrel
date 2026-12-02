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

::HttpComponentView <- class(::TransformInfoHttpComposite) {
    static jclassname = "HttpComponentView";
    static jpackage = "views";
    static jinterfaces = " TransformInterface ";
    logUtil = null;
    abeClientInformation = null;
    domNodeInterfaceVector = null;
    transformDocumentInterface = null;
    NO_TYPE = 0;

    function initFields_HttpComponentView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
        this.transformDocumentInterface = null;
        this.NO_TYPE = 0;
    }
    

    function jinit_HttpComponentView_1(transformInfoInterface) {
        ::TransformInfoHttpComposite.jinit_TransformInfoHttpComposite_1.call(this, transformInfoInterface);
        this.initFields_HttpComponentView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        this.domNodeInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.setTransformDocumentInterface_1(::TransformHttpRequestDocumentFactory.getInstance_2(this.getPageContext_0(), this.getWeblisketSession_0()));
        return this;
    }
    

    function getTypeId_0() {
        return this.NO_TYPE;
    }
    

    function getTransformDocumentInterface_0() {
        return this.transformDocumentInterface;
    }
    

    function setTransformDocumentInterface_1(transformDocumentInterface) {
        this.transformDocumentInterface = transformDocumentInterface;
    }
    

    function addDomNodeInterface_1(domNodeInterface) {
        this.domNodeInterfaceVector.add_1(domNodeInterface);
    }
    

    function toXmlDoc_0() {
        try {
            local size = this.domNodeInterfaceVector.size_0();
            for (local index = 0; (index < size); index++) {
                local domNodeInterface = this.domNodeInterfaceVector.get_1(index);
                this.transformDocumentInterface.getBaseNode_0().appendChild_1(domNodeInterface.toXmlNode_1(this.transformDocumentInterface.getDoc_0()));
            }
            return this.getTransformDocumentInterface_0().getDoc_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toXmlDoc()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getDoc_0() {
        local document = this.getTransformInfoInterface_0().getDataDocument_0();
        local node = ::DomNodeHelper.getFirstChildElement_1(document);
        if ((node != null)) {
            local dataNode = this.getTransformDocumentInterface_0().getDoc_0().importNode_2(node, true);
            if ((dataNode != null)) {
                this.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1(dataNode);
            }
        }
        return this.getTransformDocumentInterface_0().getDoc_0();
    }
    

    function view_0() {
        try {
            this.toXmlDoc_0();
            local success = ::XmlDocumentHelper.toString_1(this.getDoc_0());
            local result = ::BasicTransformer().jinit_BasicTransformer_2(this.abeClientInformation, this.getTransformInfoInterface_0()).translate_1(success);
            return result;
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
    

    function getTransformInfoInterface_0() {
        return ::TransformInfoHttpComposite.getTransformInfoInterface_0.call(this);
    }
}


