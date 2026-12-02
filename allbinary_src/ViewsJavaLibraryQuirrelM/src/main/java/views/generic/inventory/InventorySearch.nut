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

::InventorySearch <- class(::JObject) {
    static jclassname = "InventorySearch";
    static jpackage = "views.generic.inventory";
    static jinterfaces = " InventoryViewSearchInterface ";
    logUtil = null;
    commonStrings = null;
    basicItemData = null;
    searchRequest = null;

    function initFields_InventorySearch() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
    }
    

    function jinit_InventorySearch_1(searchRequest) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventorySearch();
        this.searchRequest = searchRequest;
        return this;
    }
    

    function searchSingleStaticPage_0() {
        try {
            local storeFront = this.searchRequest.getStoreFront_0();
            local searchParams = this.searchRequest.getParams_0();
            local columnValueHashMap = searchParams.get_0();
            local file = ::StaticPagesEntity().jinit_StaticPagesEntity_0().getFile_2(::jcall(storeFront, "getName_0"), ::Replace().jinit_Replace_2("-", ::CommonSeps.getInstance_0().SPACE).all_1(columnValueHashMap.get_1(this.basicItemData.KEYWORDS)));
            if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", file)) {
                return null;
            } else {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1(storeFront.getCurrentHostName_0());
                stringBuffer.append_1(storeFront.getCurrentHostNamePath_0());
                stringBuffer.append_1(storeFront.getStaticPath_0());
                stringBuffer.append_1(file);
                stringBuffer.append_1(this.searchRequest.getParams_0().getEndPage_0());
                stringBuffer.append_1(::AbPathData.getInstance_0().EXTENSION_SEP);
                stringBuffer.append_1(::InputOutputTypeData.getInstance_0().DEFAULT);
                local filePath = ::Replace().jinit_Replace_2(::CommonSeps.getInstance_0().SPACE, "%20").all_1(::jcall(stringBuffer, "toString_0"));
                return filePath;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "searchSingleStaticPage", e);
            }
            throw ::Exception().jinit_Exception_1("Failed retrieve Single Product Page Static");
            } else {
                throw jcaught0;
            }
        }
    }
    

    function searchSingleDynamicPage_0() {
        try {
            local str = this.search_0();
            return str[::jcall(this.searchRequest.getParams_0().getStartPageInt_0(), "intValue_0")];
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "searchSingleDynamicPage", e);
            }
            throw ::Exception().jinit_Exception_1("Failed retrieve Single Product Page Dynamically");
            } else {
                throw jcaught1;
            }
        }
    }
    

    function search_0() {
        local abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        local inventorySearchUtil = ::InventorySearchUtil.getInstance_0();
        local vector = inventorySearchUtil.getBasicItemIdColumn_1(this.searchRequest);
        return inventorySearchUtil.search_3(abeClientInformation, this.searchRequest, vector);
    }
    

    function getProduct_1(product) {
        local abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        return ::InventorySearchProductUtil.getInstance_0().getProduct_3(abeClientInformation, this.searchRequest, product);
    }
}


