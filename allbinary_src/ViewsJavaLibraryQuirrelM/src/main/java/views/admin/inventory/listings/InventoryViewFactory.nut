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
// package views.admin.inventory.listings

::InventoryViewFactory <- class(::JObject) {
    static jclassname = "InventoryViewFactory";
    static jpackage = "views.admin.inventory.listings";
    static jinterfaces = " ";

    function initFields_InventoryViewFactory() {
    }
    

    function jinit_InventoryViewFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventoryViewFactory();
        return this;
    }
    

    function getInstance_1(searchRequest) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            return ::InventorySearch().jinit_InventorySearch_1(searchRequest);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, "InventoryViewFactory", "getInstance(SearchRequest)", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


