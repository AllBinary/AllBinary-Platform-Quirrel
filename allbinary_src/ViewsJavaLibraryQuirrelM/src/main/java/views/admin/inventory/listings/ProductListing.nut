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

::ProductListing <- class(::JObject) {
    static jclassname = "ProductListing";
    static jpackage = "views.admin.inventory.listings";
    static jinterfaces = " ProductListingInterface ";
    logUtil = null;
    directory = null;
    basicItemData = null;
    storeFronts = null;
    staticPages = null;
    inventory = null;
    searchRequest = null;
    INVENTORY = null;

    function initFields_ProductListing() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.directory = ::Directory.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
        ;
        ;
        ;
        this.INVENTORY = ".InventoryView";
    }
    

    function jinit_ProductListing_1(searchRequest) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ProductListing();
        this.searchRequest = searchRequest;
        this.storeFronts = ::StoreFrontsEntity().jinit_StoreFrontsEntity_0();
        this.staticPages = ::StaticPagesEntity().jinit_StaticPagesEntity_0();
        this.inventory = ::InventoryEntity().jinit_InventoryEntity_0();
        return this;
    }
    

    function getHashSet_1(storeFront) {
        local inventoryColumnUtil = ::InventoryColumnUtil.getInstance_0();
        local keywords = inventoryColumnUtil.getColumnWhereLike_3(this.inventory, storeFront.getCategoryPath_0(), this.basicItemData.KEYWORDS);
        local subStoreVector = storeFront.getSubStores_0();
        local size = subStoreVector.size_0();
        for (local index = 0; (index < size); index++) {
            local subStore = subStoreVector.get_1(index);
            local substoreKeywords = inventoryColumnUtil.getColumnWhereLike_3(this.inventory, (::AbPathData.getInstance_0().SEPARATOR + subStore), this.basicItemData.CATEGORY);
            keywords.addAllList_1(substoreKeywords);
        }
        local uniqueTokens = ::UniqueTokens().jinit_UniqueTokens_0();
        local keywordHashSet = uniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens_1(keywords);
        return keywordHashSet;
    }
    

    function savePage_2(file, data) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().STATICPAGEGENERATIONLOGGING)) {
            this.logUtil.putF_3(("Creating File: " + file), this, "generateAll()");
        }
        local newFile = ::AbFile.createAbFile_1(file);
        if (newFile.exists_0()) {
            newFile.delete_0();
        }
        newFile.createNewFile_0();
        if (newFile.exists_0()) {
            local idOutData = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(newFile);
            idOutData.writeBytes_1(data);
            idOutData.flush_0();
            ::StreamUtil.getInstance_0().close_1(idOutData);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().STATICPAGEGENERATIONLOGGING)) {
                this.logUtil.putF_3(("Wrote Total Bytes: " + ::jstr(::jcall(newFile, "length_0"))), this, "generateAll()");
            }
        } else {
            throw ::Exception().jinit_Exception_1(("Could Not Create: " + file));
        }
    }
    

    function create_4(keywordData, keywordFilenameHashMap, vector, staticPath) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local hashMap = ::SpecialCharacterUtil.getHashMap_0();
        hashMap.put_2(::CommonSeps.getInstance_0().SPACE, ::StringUtil.getInstance_0().EMPTY_STRING);
        local pageName = ::Replace().jinit_Replace_1(hashMap).all_1(keywordData);
        local searchParams = this.searchRequest.getParams_0();
        searchParams.add_2(this.basicItemData.KEYWORDS, keywordData);
        searchParams.setStartPage_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.searchRequest.setParams_1(searchParams);
        this.searchRequest.setFileBaseName_1(pageName);
        local abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        local inventorySearchUtil = ::InventorySearchUtil.getInstance_0();
        local productListingPages = inventorySearchUtil.search_3(abeClientInformation, this.searchRequest, vector);
        for (local index = 0; (index < productListingPages.len()); index++) {
            if ((productListingPages[index] == null)) {
                break;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().STATICPAGEGENERATIONLOGGING)) {
                this.logUtil.putF_3(("Saving Listing: " + ::jstr(index)), this, "generateAll()");
            }
            local indexStr = ::StringUtil.getInstance_0().EMPTY_STRING;
            if ((index > 0)) {
                indexStr = ::jcall(index, "toString_0");
            }
            keywordFilenameHashMap.put_2(keywordData, (pageName + indexStr));
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(::jcall(staticPath, "toString_0"));
            stringBuffer.append_1(pageName);
            stringBuffer.append_1(indexStr);
            stringBuffer.append_1(::AbPathData.getInstance_0().EXTENSION_SEP);
            stringBuffer.append_1(::InputOutputTypeData.getInstance_0().DEFAULT);
            local file = ::jcall(stringBuffer, "toString_0");
            if (!this.directory.create_1(staticPath)) {
                throw ::Exception().jinit_Exception_1(("Could Not Create Directory: " + ::jstr(staticPath)));
            }
            this.savePage_2(file, productListingPages[index]);
        }
    }
    

    function addStaticPageInfoToDatabase_2(storeFront, keywordFilenameHashMap) {
        local keywordHashSet = keywordFilenameHashMap.keySet_0();
        local keywordArray = keywordHashSet.toArray_0();
        local size = keywordArray.len();
        for (local index = 0; (index < size); index++) {
            local insertVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local keywordData = keywordArray[index];
            local fileName = keywordFilenameHashMap.get_1(keywordData);
            insertVector.add_1(::jcall(storeFront, "getName_0"));
            insertVector.add_1(keywordData);
            insertVector.add_1(fileName);
            this.staticPages.insert_1(insertVector);
        }
    }
    

    function generateAll_0() {
        try {
            local storeFront = this.searchRequest.getStoreFront_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
            stringBuffer.append_1(::jcall(storeFront, "getName_0"));
            stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
            stringBuffer.append_1(storeFront.getStaticPath_0());
            local staticPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().STATICPAGEGENERATIONLOGGING)) {
                this.logUtil.putF_3(("Store Static Pages Path: " + ::jstr(staticPath)), this, "generateAll()");
            }
            local keywordHashSet = this.getHashSet_1(storeFront);
            local keywordArray = keywordHashSet.toArray_0();
            local size = keywordArray.len();
            local keywordFilenameHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            if ((size == 0)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1("Products For ");
                stringBuffer.append_1(::jcall(storeFront, "getName_0"));
                stringBuffer.append_1(" Store Not Found");
                return ::jcall(stringBuffer, "toString_0");
            }
            local inventorySearchUtil = ::InventorySearchUtil.getInstance_0();
            local vector = inventorySearchUtil.getBasicItemIdColumn_1(this.searchRequest);
            for (local index = 0; (index < size); index++) {
                local keywordData = keywordArray[index];
                if ((::jcall(keywordData, "length_0") > 1)) {
                    this.create_4(keywordData, keywordFilenameHashMap, vector, staticPath);
                }
            }
            this.addStaticPageInfoToDatabase_2(storeFront, keywordFilenameHashMap);
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1("Static Files Generated Successfully For ");
            stringBuffer.append_1(::jcall(storeFront, "getName_0"));
            stringBuffer.append_1(" it used packages ");
            stringBuffer.append_1(storeFront.getPackageLocation_0());
            stringBuffer.append_1(this.INVENTORY);
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function generateAll_1(storeName) {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if ((storeName != null)) {
                if ((::jcall(storeName, "compareTo_1", ::GLOBALS2.staticGet_GENERATEALLSTORES()) != 0)) {
                    this.searchRequest.setStoreFront_1(this.storeFronts.getStoreFrontInterface_1(storeName));
                    stringBuffer.append_1(this.generateAll_0());
                    stringBuffer.append_1("<br />");
                } else {
                    local storeFrontVector = this.storeFronts.getStoreFrontNames_0();
                    local size = storeFrontVector.size_0();
                    for (local index = 0; (index < size); index++) {
                        storeName = storeFrontVector.get_1(index);
                        this.searchRequest.setStoreFront_1(this.storeFronts.getStoreFrontInterface_1(storeName));
                        stringBuffer.append_1(this.generateAll_0());
                        stringBuffer.append_1("<br />");
                    }
                }
            } else {
                return "Generation Failed No Store Specified<br/>";
            }
            stringBuffer.append_1("All Static Pages Generated<br/>");
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


