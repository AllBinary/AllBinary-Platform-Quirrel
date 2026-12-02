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

::TableSearchRequest <- class(::JObject) {
    static jclassname = "TableSearchRequest";
    static jpackage = "org.allbinary.logic.control.search";
    static jinterfaces = " ";
    xslFile = null;
    pageName = null;
    contentType = null;
    keywords = null;
    searchParams = null;

    function initFields_TableSearchRequest() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_TableSearchRequest_4(keywords, searchParams, xslFile, contentType) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TableSearchRequest();
        this.keywords = keywords;
        this.searchParams = searchParams;
        this.xslFile = xslFile;
        this.pageName = this.pageName;
        this.contentType = contentType;
        return this;
    }
    

    function setKeywords_1(value) {
        this.keywords = value;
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
    

    function getKeywords_0() {
        return this.keywords;
    }
    

    function getParams_0() {
        return this.searchParams;
    }
    

    function getXslFile_0() {
        local path = ((::URLGLOBALS.getMainPath_0() + ::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH) + this.xslFile);
        return path;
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


