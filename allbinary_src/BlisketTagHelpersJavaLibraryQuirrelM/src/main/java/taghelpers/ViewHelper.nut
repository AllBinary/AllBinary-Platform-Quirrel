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
// package taghelpers

::ViewHelper <- class(::JObject) {
    static jclassname = "ViewHelper";
    static jpackage = "taghelpers";
    static jinterfaces = " TransformInterface ";
    logUtil = null;
    commonStrings = null;
    abeClientInformation = null;
    componentInterface = null;
    NO_TYPE = 0;

    function initFields_ViewHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
        this.NO_TYPE = 0;
    }
    

    function jinit_ViewHelper_2(hashMap, pageContext) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ViewHelper();
        this.componentInterface = ::TransformFactory.getInstance_0().getInstance_3(this.abeClientInformation, hashMap, pageContext);
        return this;
    }
    

    function getTypeId_0() {
        return this.NO_TYPE;
    }
    

    function view_0() {
        try {
            return this.componentInterface.view_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to View: ";
            if ((this.componentInterface != null)) {
                error_ = (error_ + ::jstr(::jcall(::jgetclass(this.componentInterface), "getName_0")));
            } else {
                error_ = (error_ + ::jstr("Unknown"));
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toXmlDoc_0() {
        try {
            throw ::Exception().jinit_Exception_1(("Hmm: " + ::jstr(this.componentInterface.getTransformDocumentInterface_0().getDoc_0())));
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to View: ";
            if ((this.componentInterface != null)) {
                error_ = (error_ + ::jstr(::jcall(::jgetclass(this.componentInterface), "getName_0")));
            } else {
                error_ = (error_ + ::jstr("Unknown"));
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getViewObject_0() {
        return this.componentInterface;
    }
    

    function getTransformInfoInterface_0() {
        return this.componentInterface.getTransformInfoInterface_0();
    }
    

    function getTransformDocumentInterface_0() {
        return null;
    }
    

    function setTransformDocumentInterface_1(viewDocumentInterface) {
        return;
    }
}


