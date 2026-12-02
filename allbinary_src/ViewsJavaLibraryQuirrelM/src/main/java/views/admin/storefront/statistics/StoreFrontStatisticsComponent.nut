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
// package views.admin.storefront.statistics

::StoreFrontStatisticsComponent <- class(::HttpStoreComponentView) {
    static jclassname = "StoreFrontStatisticsComponent";
    static jpackage = "views.admin.storefront.statistics";
    static jinterfaces = " ";
    logUtil = null;
    newStoreFrontInterface = null;
    domNodeInterface = null;

    function initFields_StoreFrontStatisticsComponent() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_StoreFrontStatisticsComponent_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_StoreFrontStatisticsComponent();
        this.newStoreFrontInterface = ::StoreFrontFactory.getInstance_1(transformInfoInterface.getStoreName_0());
        this.domNodeInterface = ::RealTimeStoreFrontStatisticsView().jinit_RealTimeStoreFrontStatisticsView_2(::RealTimeStoreFrontStatistics().jinit_RealTimeStoreFrontStatistics_1(this.newStoreFrontInterface), this.getWeblisketSession_0().getRole_0());
        return this;
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.domNodeInterface);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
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


