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

::InventorySearchUtil <- class(::JObject) {
    static jclassname = "InventorySearchUtil";
    static jpackage = "views.generic.inventory";
    static jinterfaces = " ";
    static jclinitstate = [0, "InventorySearchUtil"];
    logUtil = null;
    commonStrings = null;
    commonPhoneStrings = null;
    basicItemData = null;

    function initFields_InventorySearchUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
    }

    function jinit_InventorySearchUtil_0() {
        if (::InventorySearchUtil.jclinitstate[0] != 3) ::jclinit(::InventorySearchUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventorySearchUtil();
        return this;
    }
    function staticGet_instance() {
        if (::InventorySearchUtil.jclinitstate[0] != 3) {
            ::jclinit(::InventorySearchUtil);
            if (!("InventorySearchUtil.instance" in ::jstatic)) {
                ::jstatic["InventorySearchUtil.instance"] <- null;
                ::jstatic["InventorySearchUtil.instance"] <- ::InventorySearchUtil().jinit_InventorySearchUtil_0();
            }
        }
        return ::jstatic["InventorySearchUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::InventorySearchUtil.jclinitstate[0] != 3) ::jclinit(::InventorySearchUtil);
        ::jstatic["InventorySearchUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InventorySearchUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InventorySearchUtil.staticGet_instance();
    }
    

    function getBasicItemIdColumn_1(searchRequest) {
        local inventoryEntityInterface = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
        local storeFrontInterface = searchRequest.getStoreFront_0();
        local inventorySearchUtil = ::InventoryColumnUtil.getInstance_0();
        local column = inventorySearchUtil.getColumnWhereLike_3(inventoryEntityInterface, storeFrontInterface.getCategoryPath_0(), this.basicItemData.ID);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF_3(("Number Of Items Found: " + ::jstr(column.size_0())), this, "search");
        }
        local subStoreVector = storeFrontInterface.getSubStores_0();
        local size = subStoreVector.size_0();
        for (local index = 0; (index < size); index++) {
            local subStore = subStoreVector.get_1(index);
            local substoreIdColumn = inventorySearchUtil.getColumnWhereLike_3(inventoryEntityInterface, subStore, this.basicItemData.ID);
            column.addAllList_1(substoreIdColumn);
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF_3(("Number Of Items Found Including SubStores: " + ::jstr(column.size_0())), this, "search");
        }
        return column;
    }
    

    function getNoResults_2(viewDocumentInterface, inventoryNode) {
        inventoryNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), ::SearchData.staticGet_TOTAL_NUMBER_PAGES(), this.commonPhoneStrings.ZERO));
        inventoryNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), ::SearchData.staticGet_TOTAL_NUMBER_ITEMS(), this.commonPhoneStrings.ZERO));
        local success = ::XmlDocumentHelper.toString_1(viewDocumentInterface.getDoc_0());
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF_3(("No Results Xml: " + success), this, "search");
        }
        return success;
    }
    

    function search_3(abeClientInformation, searchRequest, column) {
        try {
            local inventoryEntityInterface = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
            local searchParams = searchRequest.getParams_0();
            local startPage = ::jcall(searchParams.getStartPageInt_0(), "intValue_0");
            local endPage = ::jcall(searchParams.getEndPageInt_0(), "intValue_0");
            local pageLength = ::jcall(searchParams.getLengthInt_0(), "intValue_0");
            local savedPagesInRange = 0;
            local columnValueHashMap = searchParams.get_0();
            local keyword = ::Replace().jinit_Replace_2("-", ::CommonSeps.getInstance_0().SPACE).all_1(columnValueHashMap.get_1(this.basicItemData.KEYWORDS));
            if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", keyword)) {
                return null;
            }
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if ((startPage >= 0)) {
                if ((pageLength == 0)) {
                    pageLength = ::SearchData.staticGet_DEFAULT_PAGE_LENGTH();
                }
                local MAXPAGES = 100;
                local productListingPages = ::jnewarray(MAXPAGES, null);
                local documents = ::jnewarray(MAXPAGES, null);
                local inventoryNodes = ::jnewarray(MAXPAGES, null);
                keyword = ::jcall(keyword, "toUpperCase_0");
                local lastPage = ::jint(-1);
                local numberOfResultsOnCurrentPage = 0;
                local numberOfResults = 0;
                local viewDocumentInterface = ::TransformStoreDocumentFactory.getInstance_1(searchRequest);
                local inventoryNode = viewDocumentInterface.getDoc_0().createElement_1(::InventoryData.staticGet_INVENTORY());
                viewDocumentInterface.getBaseNode_0().appendChild_1(inventoryNode);
                inventoryNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), ::SearchData.staticGet_PAGE(), ::jcall(startPage, "toString_0")));
                if ((searchRequest.getFileBaseName_0() != null)) {
                    inventoryNode.appendChild_1(searchRequest.getFileBaseNameNode_1(viewDocumentInterface.getDoc_0()));
                }
                local currentPage = ::jint(-1);
                local size = column.size_0();
                for (local index = 0; (index < size); index++) {
                    local product = ::jnewstring(column.get_1(index));
                    local itemInterface = inventoryEntityInterface.getItem_1(product);
                    local keywords = itemInterface.getKeywords_0();
                    keywords = ::jcall(keywords, "toUpperCase_0");
                    if ((::jcall(keywords, "indexOf_1", keyword) != ::jint(-1))) {
                        if (((::jint(currentPage + 1) >= startPage) && (::jint(currentPage + 1) <= endPage))) {
                            local itemNode = ::BasicItemView().jinit_BasicItemView_2(itemInterface, ::BasicArrayListD().jinit_BasicArrayListD_0()).toXmlNode_1(viewDocumentInterface.getDoc_0());
                            itemNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), ::BasketData.staticGet_ITEMTOTALINBASKET(), this.commonPhoneStrings.ONE));
                            inventoryNode.appendChild_1(itemNode.cloneNode_1(true));
                        }
                        currentPage = ::jint((::jint((::jint(numberOfResults + 1)) / pageLength)) - 1);
                        numberOfResultsOnCurrentPage += (numberOfResultsOnCurrentPage != 2147483647 ? 1 : -4294967295);
                        if ((lastPage < currentPage)) {
                            if (((currentPage >= startPage) && (currentPage <= endPage))) {
                                inventoryNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), ::SearchData.staticGet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), ::jcall(numberOfResultsOnCurrentPage, "toString_0")));
                                documents[currentPage] = viewDocumentInterface.getDoc_0();
                                inventoryNodes[currentPage] = inventoryNode;
                                savedPagesInRange += (savedPagesInRange != 2147483647 ? 1 : -4294967295);
                                viewDocumentInterface = ::TransformStoreDocumentFactory.getInstance_1(searchRequest);
                                inventoryNode = viewDocumentInterface.getDoc_0().createElement_1(::InventoryData.staticGet_INVENTORY());
                                viewDocumentInterface.getBaseNode_0().appendChild_1(inventoryNode);
                                inventoryNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), ::SearchData.staticGet_PAGE(), ::jcall(::jint(currentPage + 1), "toString_0")));
                                if ((searchRequest.getFileBaseName_0() != null)) {
                                    inventoryNode.appendChild_1(searchRequest.getFileBaseNameNode_1(viewDocumentInterface.getDoc_0()));
                                }
                            }
                            lastPage = currentPage;
                            numberOfResultsOnCurrentPage = 0;
                        }
                        numberOfResults += (numberOfResults != 2147483647 ? 1 : -4294967295);
                        if ((lastPage >= ::jint(MAXPAGES - 1))) {
                            break;
                        }
                    }
                }
                if (((numberOfResultsOnCurrentPage > 0) && (((::jint(currentPage + 1) >= startPage) && (::jint(currentPage + 1) <= endPage))))) {
                    inventoryNode.appendChild_1(::ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), ::SearchData.staticGet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), ::jcall(::jint(numberOfResultsOnCurrentPage - 1), "toString_0")));
                    documents[::jint(lastPage + 1)] = viewDocumentInterface.getDoc_0();
                    inventoryNodes[::jint(lastPage + 1)] = inventoryNode;
                    savedPagesInRange += (savedPagesInRange != 2147483647 ? 1 : -4294967295);
                }
                if ((numberOfResultsOnCurrentPage > 0)) {
                    lastPage += (lastPage != 2147483647 ? 1 : -4294967295);
                }
                if ((endPage > ::jint(MAXPAGES - 1))) {
                    endPage = ::jint(MAXPAGES - 1);
                }
                for (local index = startPage; (index <= endPage); index += (index != 2147483647 ? 1 : -4294967295)) {
                    if ((index <= lastPage)) {
                        local tempDocument = documents[index];
                        inventoryNodes[index].appendChild_1(::ModDomHelper.createNameValueNodes_3(tempDocument, ::SearchData.staticGet_TOTAL_NUMBER_PAGES(), ::jcall(::jint(lastPage + 1), "toString_0")));
                        inventoryNodes[index].appendChild_1(::ModDomHelper.createNameValueNodes_3(tempDocument, ::SearchData.staticGet_TOTAL_NUMBER_ITEMS(), ::jcall(numberOfResults, "toString_0")));
                        for (local pageIndex = 0; (pageIndex <= lastPage); pageIndex += (pageIndex != 2147483647 ? 1 : -4294967295)) {
                            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                            stringBuffer.append_1(searchRequest.getFileBaseName_0());
                            if ((::jcall(stringBuffer, "length_0") > 0)) {
                                if ((pageIndex != 0)) {
                                    stringBuffer.append_1(::Integer.toString_1(pageIndex));
                                }
                                inventoryNodes[index].appendChild_1(::ModDomHelper.createNameValueNodes_4(tempDocument, ::SearchData.staticGet_PAGE_INFO(), ::Integer.toString_1(pageIndex), ::jcall(stringBuffer, "toString_0")));
                            } else {
                                inventoryNodes[index].appendChild_1(::ModDomHelper.createNameValueNodes_4(tempDocument, ::SearchData.staticGet_PAGE_INFO(), ::Integer.toString_1(pageIndex), ::SearchData.staticGet_SEARCH()));
                            }
                        }
                        local success = ::XmlDocumentHelper.toString_1(tempDocument);
                        productListingPages[index] = ::StoreTransformer().jinit_StoreTransformer_2(abeClientInformation, ::TransformInfoHttpSearch().jinit_TransformInfoHttpSearch_1(searchRequest)).translate_1(success);
                    }
                }
                if ((savedPagesInRange == 0)) {
                    local result = this.getNoResults_2(viewDocumentInterface, inventoryNode);
                    productListingPages[0] = ::StoreTransformer().jinit_StoreTransformer_2(abeClientInformation, ::TransformInfoHttpSearch().jinit_TransformInfoHttpSearch_1(searchRequest)).translate_1(result);
                }
                return productListingPages;
            } else {
                return null;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "search", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


