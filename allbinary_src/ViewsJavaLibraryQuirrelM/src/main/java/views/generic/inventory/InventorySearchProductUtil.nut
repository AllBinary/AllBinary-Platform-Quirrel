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
// package views.generic.inventory

::InventorySearchProductUtil <- class(::JObject) {
    static jclassname = "InventorySearchProductUtil";
    static jpackage = "views.generic.inventory";
    static jinterfaces = " ";
    static jclinitstate = [0, "InventorySearchProductUtil"];
    logUtil = null;
    commonStrings = null;
    ITEM_NOT_FOUND = null;

    function initFields_InventorySearchProductUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.ITEM_NOT_FOUND = "Item Not Found.";
    }

    function jinit_InventorySearchProductUtil_0() {
        if (::InventorySearchProductUtil.jclinitstate[0] != 3) ::jclinit(::InventorySearchProductUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventorySearchProductUtil();
        return this;
    }
    function staticGet_instance() {
        if (::InventorySearchProductUtil.jclinitstate[0] != 3) {
            ::jclinit(::InventorySearchProductUtil);
            if (!("InventorySearchProductUtil.instance" in ::jstatic)) {
                ::jstatic["InventorySearchProductUtil.instance"] <- null;
                ::jstatic["InventorySearchProductUtil.instance"] <- ::InventorySearchProductUtil().jinit_InventorySearchProductUtil_0();
            }
        }
        return ::jstatic["InventorySearchProductUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::InventorySearchProductUtil.jclinitstate[0] != 3) ::jclinit(::InventorySearchProductUtil);
        ::jstatic["InventorySearchProductUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InventorySearchProductUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InventorySearchProductUtil.staticGet_instance();
    }
    

    function getProduct_3(abeClientInformation, searchRequest, product) {
        try {
            local inventoryEntityInterface = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
            local itemInterface = inventoryEntityInterface.getItem_1(product);
            if ((itemInterface != null)) {
                local viewDocumentInterface = ::TransformStoreDocumentFactory.getInstance_1(searchRequest);
                viewDocumentInterface.getBaseNode_0().appendChild_1(::BasicItemView().jinit_BasicItemView_2(itemInterface, ::BasicArrayListD().jinit_BasicArrayListD_0()).toXmlNode_1(viewDocumentInterface.getDoc_0()));
                local success = ::XmlDocumentHelper.toString_1(viewDocumentInterface.getDoc_0());
                local outputStr = ::StoreTransformer().jinit_StoreTransformer_2(abeClientInformation, ::TransformInfoHttpSearch().jinit_TransformInfoHttpSearch_1(searchRequest)).translate_1(success);
                return outputStr;
            } else {
                return this.ITEM_NOT_FOUND;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "getProduct", e);
            }
            throw ::Exception().jinit_Exception_1("Failed to getProduct");
            } else {
                throw jcaught0;
            }
        }
    }
}


