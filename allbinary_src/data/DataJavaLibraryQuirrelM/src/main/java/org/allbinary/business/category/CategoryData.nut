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
// package org.allbinary.business.category

::CategoryData <- class(::JObject) {
    static jclassname = "CategoryData";
    static jpackage = "org.allbinary.business.category";
    static jinterfaces = " ";
    static jclinitstate = [0, "CategoryData"];
    PARENT = null;
    NAME = null;
    PATH = null;
    LABEL = null;
    VIEW = null;
    LEVEL = null;
    REQUEST = null;
    ROOTCATEGORY = null;
    UNCRYPTED_EXTENSION = null;
    ENCRYPTED_EXTENSION = null;

    function initFields_CategoryData() {
        this.PARENT = "CATEGORY_PARENT";
        this.NAME = "CATEGORY_NAME";
        this.PATH = "CATEGORY_PATH";
        this.LABEL = "CATEGORY_LABEL";
        this.VIEW = "CATEGORY_VIEW_CATEGORY";
        this.LEVEL = "CATEGORY_LEVEL";
        this.REQUEST = "request";
        this.ROOTCATEGORY = "Category";
        this.UNCRYPTED_EXTENSION = ::CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION;
        this.ENCRYPTED_EXTENSION = ::CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION;
    }
    function staticGet_instance() {
        if (::CategoryData.jclinitstate[0] != 3) {
            ::jclinit(::CategoryData);
            if (!("CategoryData.instance" in ::jstatic)) {
                ::jstatic["CategoryData.instance"] <- null;
                ::jstatic["CategoryData.instance"] <- ::CategoryData().jinit_CategoryData_0();
            }
        }
        return ::jstatic["CategoryData.instance"];
    }
    function staticSet_instance(value) {
        if (::CategoryData.jclinitstate[0] != 3) ::jclinit(::CategoryData);
        ::jstatic["CategoryData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CategoryData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CategoryData.staticGet_instance();
    }
    

    function jinit_CategoryData_0() {
        if (::CategoryData.jclinitstate[0] != 3) ::jclinit(::CategoryData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryData();
        return this;
    }
}


