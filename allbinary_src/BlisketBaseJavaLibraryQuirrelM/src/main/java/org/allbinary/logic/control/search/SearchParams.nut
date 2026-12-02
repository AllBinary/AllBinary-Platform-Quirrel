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
// package org.allbinary.logic.control.search

::SearchParams <- class(::JObject) {
    static jclassname = "SearchParams";
    static jpackage = "org.allbinary.logic.control.search";
    static jinterfaces = " ";
    columnsAndSearchValues = null;
    order = null;
    sortBy = null;
    listLength = null;
    startPage = null;
    endPage = null;

    function initFields_SearchParams() {
        ;
        this.order = null;
        this.sortBy = null;
        this.listLength = null;
        this.startPage = null;
        this.endPage = null;
    }
    

    function jinit_SearchParams_1(request) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SearchParams();
        this.columnsAndSearchValues = ::StdUtil.getInstance_0().createHashMap_0();
        this.setLength_1(request.getParameter_1(::SearchData.staticGet_LENGTH()));
        this.setOrder_1(request.getParameter_1(::SearchData.staticGet_ORDER()));
        local page = request.getParameter_1(::SearchData.staticGet_PAGE());
        this.setStartPage_1(page);
        this.setEndPage_1(page);
        this.setSortBy_1(request.getParameter_1(::SearchData.staticGet_SORTBY()));
        local index = 0;
        local columnName = request.getParameter_1((::SearchData.staticGet_COLUMNNAME() + "[0]"));
        local columnValue = request.getParameter_1((::SearchData.staticGet_COLUMNVALUE() + "[0]"));
        while ((columnName != null)) {
            this.add_2(columnName, columnValue);
            index++;
            columnName = request.getParameter_1((((::SearchData.staticGet_COLUMNNAME() + "[") + ::jstr(index)) + "]"));
            columnValue = request.getParameter_1((((::SearchData.staticGet_COLUMNVALUE() + "[") + ::jstr(index)) + "]"));
        }
        return this;
    }
    

    function add_2(column, value) {
        this.columnsAndSearchValues.put_2(column, value);
    }
    

    function setOrder_1(value) {
        this.order = value;
    }
    

    function setSortBy_1(value) {
        this.sortBy = value;
    }
    

    function setLength_1(value) {
        this.listLength = value;
    }
    

    function setStartPage_1(value) {
        this.startPage = value;
    }
    

    function setEndPage_1(value) {
        this.endPage = value;
    }
    

    function get_0() {
        return this.columnsAndSearchValues;
    }
    

    function getOrder_0() {
        return this.order;
    }
    

    function getSortBy_0() {
        return this.sortBy;
    }
    

    function getLength_0() {
        return this.listLength;
    }
    

    function getLengthInt_0() {
        if ((this.listLength != null)) {
            return this.listLength;
        } else {
            return 0;
        }
    }
    

    function getStartPage_0() {
        return this.startPage;
    }
    

    function getEndPage_0() {
        return this.endPage;
    }
    

    function getStartPageInt_0() {
        if ((this.startPage != null)) {
            return this.startPage;
        } else {
            return 0;
        }
    }
    

    function getEndPageInt_0() {
        if ((this.endPage != null)) {
            return this.endPage;
        } else {
            return 0;
        }
    }
    

    function getParamsNode_1(document) {
        local paramsNode = ::ModDomHelper.createNameValueNodes_3(document, ::SearchData.staticGet_PARAMS(), ::SearchData.staticGet_PARAMS());
        paramsNode.appendChild_1(this.getFieldsNode_1(document));
        paramsNode.appendChild_1(this.getOrderNode_1(document));
        paramsNode.appendChild_1(this.getSortByNode_1(document));
        paramsNode.appendChild_1(this.getLengthNode_1(document));
        return paramsNode;
    }
    

    function getFieldsNode_1(document) {
        local fieldsNode = ::ModDomHelper.createNameValueNodes_3(document, ::SearchData.staticGet_FIELDS(), ::jcall(this.columnsAndSearchValues.size_0(), "toString_0"));
        local set = this.columnsAndSearchValues.keySet_0();
        local searchValueArray = set.toArray_0();
        local size = searchValueArray.len();
        for (local index = 0; (index < size); index++) {
            local key = searchValueArray[index];
            local searchValue = this.columnsAndSearchValues.get_1(key);
            fieldsNode.appendChild_1(::ModDomHelper.createNameValueNodes_4(document, ::SearchData.staticGet_FIELD(), key, ::ToDomHelper.convertNull_1(searchValue)));
        }
        return fieldsNode;
    }
    

    function getOrderNode_1(document) {
        return ::ModDomHelper.createNameValueNodes_3(document, ::SearchData.staticGet_ORDER(), ::ToDomHelper.convertNull_1(this.getOrder_0()));
    }
    

    function getSortByNode_1(document) {
        return ::ModDomHelper.createNameValueNodes_3(document, ::SearchData.staticGet_SORTBY(), ::ToDomHelper.convertNull_1(this.getSortBy_0()));
    }
    

    function getLengthNode_1(document) {
        return ::ModDomHelper.createNameValueNodes_3(document, ::SearchData.staticGet_LENGTH(), ::ToDomHelper.convertNull_1(this.getLength_0()));
    }
}


