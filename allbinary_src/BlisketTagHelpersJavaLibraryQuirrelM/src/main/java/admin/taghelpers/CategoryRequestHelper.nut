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
// package admin.taghelpers

::CategoryRequestHelper <- class(::ModifyTable) {
    static jclassname = "CategoryRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    static jclinitstate = [0, "CategoryRequestHelper"];
    logUtil = null;
    pageContext = null;
    hashMap = null;
    request = null;
    categoryLoaderInterface = null;
    categoryInterface = null;
    childCategoryInterface = null;
    transformInfoInterface = null;

    function initFields_CategoryRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_categoryRequest() {
        if (::CategoryRequestHelper.jclinitstate[0] != 3) {
            ::jclinit(::CategoryRequestHelper);
            if (!("CategoryRequestHelper.categoryRequest" in ::jstatic)) {
                ::jstatic["CategoryRequestHelper.categoryRequest"] <- null;
                ::jstatic["CategoryRequestHelper.categoryRequest"] <- ::jcall(::StringMaker().jinit_StringMaker_0().append_1("<").append_1(::CategoryData.getInstance_0().REQUEST).append_1(">"), "toString_0");
            }
        }
        return ::jstatic["CategoryRequestHelper.categoryRequest"];
    }
    function staticSet_categoryRequest(value) {
        if (::CategoryRequestHelper.jclinitstate[0] != 3) ::jclinit(::CategoryRequestHelper);
        ::jstatic["CategoryRequestHelper.categoryRequest"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CategoryRequestHelper, ["categoryRequest"]);
    }
    

    function jinit_CategoryRequestHelper_2(hashMap, pageContext) {
        if (::CategoryRequestHelper.jclinitstate[0] != 3) ::jclinit(::CategoryRequestHelper);
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_CategoryRequestHelper();
        try {
            this.request = pageContext.getRequest_0();
            this.pageContext = pageContext;
            this.hashMap = hashMap;
            this.getXmlData_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "CategoryRequestHelper()", e);
            }
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function getXmlData_0() {
        try {
            local map = this.request.getParameterMap_0();
            local categoryData = ::CategoryData.getInstance_0();
            local keys = map.keySet_0();
            local keyArray = keys.toArray_0();
            local size = keyArray.len();
            if ((size > 0)) {
                local xmlRequest = keyArray[0];
                local index = 1;
                while (((index < size) && !::jcall(xmlRequest, "startsWith_1", ::CategoryRequestHelper.staticGet_categoryRequest()))) {
                    xmlRequest = keyArray[index];
                    if (::jcall(xmlRequest, "startsWith_1", ::CategoryRequestHelper.staticGet_categoryRequest())) {
                        break;
                    }
                }
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                    this.logUtil.putF_3(xmlRequest, this, "getXmlData()");
                }
                local document = ::DomDocumentHelper.create_1(xmlRequest);
                local requestNode = ::DomSearchHelper.getNode_2(categoryData.REQUEST, document.getChildNodes_0());
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                    this.logUtil.putF_3(::XmlDocumentHelper.toString_1(document), this, "getXmlData()");
                }
                this.setCategoryLoader_1(requestNode);
                local parentCategoryNode = ::DomSearchHelper.getNode_2(categoryData.PARENT, requestNode.getChildNodes_0());
                local categoryNode = ::DomSearchHelper.getNode_2(categoryData.NAME, parentCategoryNode.getChildNodes_0());
                this.categoryInterface = ::StoreCategoryFactory().jinit_StoreCategoryFactory_1(this.transformInfoInterface).getRootInstanceFromNode_1(categoryNode);
                this.categoryInterface = this.categoryLoaderInterface.get_1(this.categoryInterface);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                    this.categoryInterface.log_0();
                    this.logUtil.putF_3("Loaded Parent Category", this, "getXmlData()");
                }
                local childCategoryNode = ::DomSearchHelper.getNodeNoThrow_2(categoryData.NAME, requestNode.getChildNodes_0());
                if ((childCategoryNode != null)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                        this.logUtil.putF_3("Loading Child Category", this, "getXmlData()");
                    }
                    this.childCategoryInterface = ::StoreCategoryFactory().jinit_StoreCategoryFactory_1(this.transformInfoInterface).getInstance_1(childCategoryNode);
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                        this.childCategoryInterface.log_0();
                        this.logUtil.putF_3("Loaded Child Category", this, "getXmlData()");
                    }
                } else {
                    this.childCategoryInterface = this.categoryInterface;
                }
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getXmlData()", e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function setCategoryLoader_1(requestNode) {
        local storeNameNode = ::DomSearchHelper.getNode_2(::StoreFrontData.getInstance_0().NAME, requestNode.getChildNodes_0());
        if ((storeNameNode != null)) {
            local storeName = ::DomNodeHelper.getTextNodeValue_1(storeNameNode);
            if ((storeName != null)) {
                local storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
                this.transformInfoInterface = ::TransformInfoBasic().jinit_TransformInfoBasic_3(storeFrontInterface, this.hashMap, this.pageContext);
                if ((this.transformInfoInterface == null)) {
                    throw ::Exception().jinit_Exception_1("TransformInfo null");
                }
                local storeCategoryFactory = ::StoreCategoryFactory().jinit_StoreCategoryFactory_1(this.transformInfoInterface);
                this.categoryLoaderInterface = ::CategoryLoaderFactory.getInstance_1(storeCategoryFactory);
            } else {
                throw ::Exception().jinit_Exception_1(("Store Name Error: " + storeName));
            }
        }
    }
    

    function insert_0() {
        try {
            local success = "Successfully Added the following to the Category table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3("inserting", this, "insert()");
            }
            this.categoryLoaderInterface.insert_2(this.categoryInterface, this.childCategoryInterface);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "insert()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to add item to Category";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function delete_0() {
        try {
            local success = ((("Successfully Removed " + ::CategoryData.getInstance_0().NAME) + "=") + ::jstr(this.childCategoryInterface.getPath_0()));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3("Deleting", this, "delete()");
            }
            this.categoryLoaderInterface.delete_2(this.categoryInterface, this.childCategoryInterface);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "delete()");
            }
            return success;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            try {
                local error_ = ("Failed to remove category: " + ::jstr(this.childCategoryInterface.getPath_0()));
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                    this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e);
                }
                return error_;
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "Exception")) {
                    local e2 = jcaught4;
                local error_ = "Failed to remove category and show the path of the failed category";
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                    this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e2);
                }
                return error_;
                } else {
                    throw jcaught4;
                }
            }
            } else {
                throw jcaught3;
            }
        }
    }
    

    function viewCategory_0() {
        try {
            local document = ::CategoryComponent().jinit_CategoryComponent_1(this.childCategoryInterface).toXmlDoc_0();
            local xmlString = ::XmlDocumentHelper.toString_1(document);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(xmlString, this, "viewCategory()");
            }
            return xmlString;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            local error_ = "Failed to get Category";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "viewCategory()", e);
            }
            return error_;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function viewCategories_0() {
        try {
            local success = ::StringUtil.getInstance_0().EMPTY_STRING;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "viewCategories()");
            }
            return success;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            local error_ = "Failed to view Categories table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "viewCategories()", e);
            }
            return error_;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function update_0() {
        try {
            local success = "New Item Successfully added";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "update()");
            }
            return success;
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            local error_ = "Failed to add Item";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught7;
            }
        }
    }
}


