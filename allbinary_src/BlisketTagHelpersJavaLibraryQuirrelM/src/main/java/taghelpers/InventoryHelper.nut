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
// package taghelpers

::InventoryHelper <- class(::TagHelper) {
    static jclassname = "InventoryHelper";
    static jpackage = "taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    basicItemData = null;
    weblisketSession = null;
    response = null;
    request = null;
    streetAddress = null;
    id = null;
    searchRequest = null;

    function initFields_InventoryHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        this.weblisketSession = null;
        ;
        ;
        this.streetAddress = null;
        this.id = null;
        this.searchRequest = null;
    }
    

    function jinit_InventoryHelper_2(propertiesHashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_InventoryHelper();
        this.response = pageContext.getResponse_0();
        this.request = pageContext.getRequest_0();
        local storeName = propertiesHashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        local xslFile = propertiesHashMap.get_1(::TransformInfoData.getInstance_0().TEMPLATEFILENAME);
        if ((storeName != null)) {
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
            local contentType = ::AcceptableResponseGenerator.getInstance_0().get_1(this.request);
            local searchParams = ::SearchParams().jinit_SearchParams_1(this.request);
            this.searchRequest = ::SearchRequest().jinit_SearchRequest_6(storeFrontInterface, searchParams, xslFile, contentType, propertiesHashMap, pageContext);
        }
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.id = this.request.getParameter_1(this.basicItemData.ID);
    }
    

    function viewSummary_0() {
        try {
            local inventoryViewSearchInterface = ::InventoryViewFactory.getInstance_1(this.searchRequest);
            local result = inventoryViewSearchInterface.getProduct_1(this.id);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3("Successfull Inventory View Summary", this, "viewSummary()");
            }
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to View Summary";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "viewSummary()", e);
            }
            return ((((error_ + "<br>") + "Exception: ") + ::jstr(e)) + "<br>");
            } else {
                throw jcaught0;
            }
        }
    }
    

    function search_0() {
        try {
            local stringUtil = ::StringUtil.getInstance_0();
            local keywords = this.searchRequest.getParams_0().get_0().get_1(this.basicItemData.KEYWORDS);
            if (((keywords == null) || (::jcall(keywords, "compareTo_1", stringUtil.EMPTY_STRING) == 0))) {
                return "Please enter a keyword in the search field above the Search button.";
            }
            local inventoryViewSearchInterface = ::InventoryViewFactory.getInstance_1(this.searchRequest);
            local result = inventoryViewSearchInterface.searchSingleDynamicPage_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3("Successful Inventory Dynamic Search", this, "searchSingleDynamicPage()");
            }
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to search Inventory by keyword";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "searchSingleDynamicPage()", e);
            }
            return ((((error_ + "<br>") + "Exception: ") + ::jstr(e)) + "<br>");
            } else {
                throw jcaught1;
            }
        }
    }
}


