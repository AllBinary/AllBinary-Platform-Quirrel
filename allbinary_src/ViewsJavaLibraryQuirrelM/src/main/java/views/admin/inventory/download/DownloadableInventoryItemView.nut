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
// package views.admin.inventory.download

::DownloadableInventoryItemView <- class(::HttpStoreComponentView) {
    static jclassname = "DownloadableInventoryItemView";
    static jpackage = "views.admin.inventory.download";
    static jinterfaces = " RequestMapInterface ";
    logUtil = null;
    basicItemData = null;
    request = null;
    id = null;
    itemInterface = null;
    downloadableItem = null;
    requestHashMap = null;

    function initFields_DownloadableInventoryItemView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
        this.id = null;
        this.itemInterface = null;
        this.downloadableItem = null;
        this.requestHashMap = null;
    }
    function staticGet_TYPE_ID() {
        if (!("DownloadableInventoryItemView.TYPE_ID" in ::jstatic)) {
            ::jstatic["DownloadableInventoryItemView.TYPE_ID"] <- 0;
            ::jstatic["DownloadableInventoryItemView.TYPE_ID"] <- 11;
        }
        return ::jstatic["DownloadableInventoryItemView.TYPE_ID"];
    }
    function staticSet_TYPE_ID(value) {
        ::jstatic["DownloadableInventoryItemView.TYPE_ID"] <- value;
        return value;
    };
    

    function jinit_DownloadableInventoryItemView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_DownloadableInventoryItemView();
        this.request = this.getPageContext_0().getRequest_0();
        this.getFormData_0();
        return this;
    }
    

    function jinit_DownloadableInventoryItemView_2(transformInfoInterface, empty) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_DownloadableInventoryItemView();
        this.request = this.getPageContext_0().getRequest_0();
        return this;
    }
    

    function getTypeId_0() {
        return ::DownloadableInventoryItemView.staticGet_TYPE_ID();
    }
    

    function getFormData_0() {
        this.setRequestHashMap_1(::MultipartRequestParams().jinit_MultipartRequestParams_1(this.request).toHashMap_0());
        this.id = this.getRequestHashMap_0().get_1(this.basicItemData.ID);
    }
    

    function addDomNodeInterfaces_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        if ((this.downloadableItem != null)) {
            vector.add_1(::DownloadableItemView().jinit_DownloadableItemView_1(this.downloadableItem));
        }
        this.addDomNodeInterface_1(::BasicItemView().jinit_BasicItemView_2(this.itemInterface, vector));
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
    

    function processFile_1(fileItem) {
        local fileName = ::jcall(fileItem, "getName_0");
        local fullPath = this.getItemFilePath_0();
        local itemResourceFile = ::AbFile.createAbFile_1(fullPath);
        itemResourceFile.mkdir_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(fullPath);
        stringBuffer.append_1(fileName);
        this.logUtil.putF_3(("FileName: " + fileName), this, "processFile()");
        local file = ::AbFile.createAbFile_1(::jcall(stringBuffer, "toString_0"));
        this.logUtil.putF_3(file.getPath_0(), this, "processFiles()");
        file.createNewFile_0();
        local byteArray = fileItem.get_0();
        ::FileUtil.getInstance_0().write_2(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(byteArray), file);
    }
    

    function unzip_1(fileItem) {
        local fileName = ::jcall(fileItem, "getName_0");
        local fullPath = this.getItemFilePath_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(fullPath);
        stringBuffer.append_1(fileName);
        this.logUtil.putF_3(("FileName: " + fileName), this, "unzip()");
        local file = ::AbFile.createAbFile_1(::jcall(stringBuffer, "toString_0"));
        this.logUtil.putF_3(file.getPath_0(), this, "unzip()");
        ::ZipFileUtil.getInstance_0().unzip_3(fullPath, file, fileName);
    }
    

    function getItemFilePath_0() {
        local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0());
        local filePathData = ::FilePathData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
        stringBuffer.append_1(storeFrontInterface.getCurrentHostNamePath_0());
        stringBuffer.append_1(this.itemInterface.getCategory_0());
        stringBuffer.appendchar_1(filePathData.SEPARATORCHAR);
        stringBuffer.append_1(this.itemInterface.getId_0());
        stringBuffer.appendchar_1(filePathData.SEPARATORCHAR);
        stringBuffer.append_1(this.downloadableItem.getId_0());
        stringBuffer.appendchar_1(filePathData.SEPARATORCHAR);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function setRequestHashMap_1(requestHashMap) {
        this.requestHashMap = requestHashMap;
    }
    

    function getRequestHashMap_0() {
        return this.requestHashMap;
    }
    

    function getDownloadableItem_0() {
        return this.downloadableItem;
    }
}


