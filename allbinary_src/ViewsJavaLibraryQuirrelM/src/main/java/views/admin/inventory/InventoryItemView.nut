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
// package views.admin.inventory

::InventoryItemView <- class(::HttpStoreComponentView) {
    static jclassname = "InventoryItemView";
    static jpackage = "views.admin.inventory";
    static jinterfaces = " RequestMapInterface ";
    logUtil = null;
    basicItemData = null;
    request = null;
    imageFileName = null;
    mediaData = null;
    itemInterface = null;
    downloadableItemVector = null;
    requestHashMap = null;

    function initFields_InventoryItemView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
        this.imageFileName = null;
        this.mediaData = null;
        this.itemInterface = null;
        this.downloadableItemVector = null;
        this.requestHashMap = null;
    }
    function staticGet_TYPE_ID() {
        if (!("InventoryItemView.TYPE_ID" in ::jstatic)) {
            ::jstatic["InventoryItemView.TYPE_ID"] <- 0;
            ::jstatic["InventoryItemView.TYPE_ID"] <- 10;
        }
        return ::jstatic["InventoryItemView.TYPE_ID"];
    }
    function staticSet_TYPE_ID(value) {
        ::jstatic["InventoryItemView.TYPE_ID"] <- value;
        return value;
    };
    

    function jinit_InventoryItemView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_InventoryItemView();
        this.request = this.getPageContext_0().getRequest_0();
        this.getFormData_0();
        return this;
    }
    

    function jinit_InventoryItemView_2(transformInfoInterface, empty) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_InventoryItemView();
        this.request = this.getPageContext_0().getRequest_0();
        return this;
    }
    

    function getTypeId_0() {
        return ::InventoryItemView.staticGet_TYPE_ID();
    }
    

    function getFormData_0() {
        this.setRequestHashMap_1(::MultipartRequestParams().jinit_MultipartRequestParams_1(this.request).toHashMap_0());
        local imageFileItemObject = this.getRequestHashMap_0().get_1(this.basicItemData.IMAGE);
        if (::HttpFileUploadUtil.getInstance_0().isValid_1(imageFileItemObject)) {
            local fileItem = imageFileItemObject;
            if (((fileItem != null) && (fileItem.getSize_0() > 1))) {
                this.imageFileName = ::HttpRequestUtil.getInstance_0().generateFileName_1(::jcall(fileItem, "getName_0"));
                local pathData = ::AbPathData.getInstance_0();
                local pathUtil = ::PathUtil.getInstance_0();
                this.mediaData = ::MediaData.get_1(pathData.getExtension_1(this.imageFileName));
                this.imageFileName = pathUtil.getWithoutExtension_1(this.imageFileName);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("Uploaded File Data: ");
                    stringBuffer.append_1(this.imageFileName);
                    stringBuffer.append_1(" Extension: ");
                    stringBuffer.append_1(::jcall(this.mediaData, "getName_0"));
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "getFormData()");
                }
            }
        }
        this.itemInterface = ::BasicItem().jinit_BasicItem_1(this.getRequestHashMap_0());
    }
    

    function addDomNodeInterfaces_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local downloadableItem = null;
        local size = this.downloadableItemVector.size_0();
        for (local index = 0; (index < size); index++) {
            downloadableItem = this.downloadableItemVector.get_1(index);
            vector.add_1(::DownloadableItemView().jinit_DownloadableItemView_1(downloadableItem));
        }
        this.addDomNodeInterface_1(::BasicItemView().jinit_BasicItemView_2(this.itemInterface, vector));
    }
    

    function getItemInterface_0() {
        return this.itemInterface;
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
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
    

    function processImageFiles_0() {
        local set = this.getRequestHashMap_0().keySet_0();
        local fieldNameArray = set.toArray_0();
        local size = fieldNameArray.len();
        for (local index = 0; (index < size); index++) {
            local fieldName = fieldNameArray[index];
            if ((::jcall(fieldName, "compareTo_1", this.basicItemData.IMAGE) == 0)) {
                local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0());
                local inventoryUploadMediaUtil = ::InventoryUploadMediaUtil().jinit_InventoryUploadMediaUtil_2(storeFrontInterface, this.itemInterface);
                local fileItem = this.getRequestHashMap_0().get_1(this.basicItemData.IMAGE);
                this.itemInterface = inventoryUploadMediaUtil.saveFiles_3(fileItem.get_0(), this.imageFileName, this.mediaData);
            }
        }
    }
    

    function setRequestHashMap_1(requestHashMap) {
        this.requestHashMap = requestHashMap;
    }
    

    function getRequestHashMap_0() {
        return this.requestHashMap;
    }
}


