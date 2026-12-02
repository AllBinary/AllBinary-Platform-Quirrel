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

::SearchRequest <- class(::AbContext) {
    static jclassname = "SearchRequest";
    static jpackage = "org.allbinary.logic.control.search";
    static jinterfaces = " ";
    xslFile = null;
    pageName = null;
    contentType = null;
    searchParams = null;
    storeFront = null;

    function initFields_SearchRequest() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_SearchRequest_6(storeFront, searchParams, xslFile, contentType, propertiesHashMap, pageContext) {
        ::AbContext.jinit_AbContext_2.call(this, propertiesHashMap, pageContext);
        this.initFields_SearchRequest();
        this.storeFront = storeFront;
        this.searchParams = searchParams;
        this.xslFile = xslFile;
        this.pageName = this.pageName;
        this.contentType = contentType;
        return this;
    }
    

    function setStoreFront_1(storeFront) {
        this.storeFront = storeFront;
    }
    

    function setParams_1(searchParams) {
        this.searchParams = searchParams;
    }
    

    function setXslFile_1(value) {
        this.xslFile = value;
    }
    

    function setFileBaseName_1(value) {
        this.pageName = value;
    }
    

    function setContentType_1(value) {
        this.contentType = value;
    }
    

    function getStoreFront_0() {
        return this.storeFront;
    }
    

    function getParams_0() {
        return this.searchParams;
    }
    

    function getXslFile_0() {
        return this.xslFile;
    }
    

    function getFileBaseName_0() {
        return this.pageName;
    }
    

    function getContentType_0() {
        return this.contentType;
    }
    

    function getFileBaseNameNode_1(document) {
        return ::ModDomHelper.createNameValueNodes_3(document, ::SearchData.staticGet_FILENAME(), this.getFileBaseName_0());
    }
}


