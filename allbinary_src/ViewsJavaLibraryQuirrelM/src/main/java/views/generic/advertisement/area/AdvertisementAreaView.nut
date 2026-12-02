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
// package views.generic.advertisement.area

::AdvertisementAreaView <- class(::HttpStoreComponentView) {
    static jclassname = "AdvertisementAreaView";
    static jpackage = "views.generic.advertisement.area";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    advertisementAreaName = null;

    function initFields_AdvertisementAreaView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_AdvertisementAreaView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_AdvertisementAreaView();
        this.advertisementAreaName = this.getPropertiesHashMap_0().get_1(::AdvertisementAreaData.getInstance_0().NAME);
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local advertisementAreasEntityInterface = ::AdvertisementAreasEntityFactory.getInstance_0();
            local advertisementAreaInterface = advertisementAreasEntityInterface.get_2(this.getTransformInfoInterface_0().getStoreName_0(), this.advertisementAreaName);
            return null;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            throw e;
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


