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
// package org.allbinary.business.context.modules.storefront

::StoreFrontView <- class(::JObject) {
    static jclassname = "StoreFrontView";
    static jpackage = "org.allbinary.business.context.modules.storefront";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    storeFrontInterface = null;

    function initFields_StoreFrontView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_StoreFrontView_1(storeFrontInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(("Constructing: StoreFrontView for: " + ::jcall(storeFrontInterface, "getName_0")), this, commonStrings.GET_INSTANCE);
        }
        this.storeFrontInterface = storeFrontInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.storeFrontInterface.toHashMap_0();
        local storeFrontData = ::StoreFrontData.getInstance_0();
        hashMap.put_2(storeFrontData.CURRENTHOMEHOSTNAME, this.storeFrontInterface.getCurrentHomeHostName_0());
        hashMap.put_2(storeFrontData.CURRENTHOMEHOSTNAMEPATH, this.storeFrontInterface.getCurrentHomeHostNamePath_0());
        hashMap.put_2(storeFrontData.CURRENTHOSTNAME, this.storeFrontInterface.getCurrentHostName_0());
        hashMap.put_2(storeFrontData.CURRENTHOSTNAMEPATH, this.storeFrontInterface.getCurrentHostNamePath_0());
        hashMap.put_2(::BasketData.staticGet_NAME(), this.storeFrontInterface.getBasketName_0());
        local node = ::ModDomHelper.createNameValueNodes_3(document, storeFrontData.NAME, hashMap);
        return node;
    }
}


