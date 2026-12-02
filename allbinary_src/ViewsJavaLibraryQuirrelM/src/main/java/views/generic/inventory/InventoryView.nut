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

::InventoryView <- class(::HttpStoreComponentView) {
    static jclassname = "InventoryView";
    static jpackage = "views.generic.inventory";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;

    function initFields_InventoryView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_InventoryView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_InventoryView();
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("Starting", this, "toXmlNode");
            }
            local inventoryEntityInterface = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
            local inventoryNode = document.createElement_1(::InventoryData.staticGet_INVENTORY());
            local itemVector = inventoryEntityInterface.getItems_1(::StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0()));
            inventoryNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::SearchData.staticGet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), ::jcall(itemVector.size_0(), "toString_0")));
            local size = itemVector.size_0();
            for (local index = 0; (index < size); index++) {
                local itemInterface = itemVector.get_1(index);
                if ((itemInterface != null)) {
                    local node = ::BasicItemView().jinit_BasicItemView_2(itemInterface, ::BasicArrayListD().jinit_BasicArrayListD_0()).toXmlNode_1(document);
                    inventoryNode.appendChild_1(node);
                } else {
                    this.logUtil.putF_3("Inventory", this, "toXmlNode");
                }
            }
            return inventoryNode;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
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
            local error_ = "Failed to view Inventory";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
}


