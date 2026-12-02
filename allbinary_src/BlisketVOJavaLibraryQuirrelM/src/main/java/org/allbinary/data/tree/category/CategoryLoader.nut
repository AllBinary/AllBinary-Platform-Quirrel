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
// package org.allbinary.data.tree.category

::CategoryLoader <- class(::CategoryModifierTree) {
    static jclassname = "CategoryLoader";
    static jpackage = "org.allbinary.data.tree.category";
    static jinterfaces = " CategoryLoaderInterface ";
    logUtil = null;

    function initFields_CategoryLoader() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_CategoryLoader_1(categoryFactoryInterface) {
        ::CategoryModifierTree.jinit_CategoryModifierTree_1.call(this, categoryFactoryInterface);
        this.initFields_CategoryLoader();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)");
        }
        return this;
    }
    

    function getDoc_1(categoryInterface) {
        try {
            if ((categoryInterface.getProperties_0().getPath_1(categoryInterface.getHierarchy_0()) != null)) {
                if ((categoryInterface.getHierarchy_0().getLevel_0() == 1)) {
                    local rootAbFile = ::AbFile.createAbFileFromAbPath_1(categoryInterface.getRootFilePath_0());
                    if (!rootAbFile.isDirectory_0()) {
                        rootAbFile.mkdirs_0();
                        if (!rootAbFile.isDirectory_0()) {
                            throw ::Exception().jinit_Exception_1("Could Not Create Directory");
                        }
                        this.save_1(categoryInterface);
                    }
                }
                local fileAbPath = categoryInterface.getFilePath_0();
                local cryptFileReader = ::CryptFileReader().jinit_CryptFileReader_2(::CategoryData.getInstance_0().UNCRYPTED_EXTENSION, ::CategoryData.getInstance_0().ENCRYPTED_EXTENSION);
                local document = ::DomDocumentHelper.create_1(cryptFileReader.get_1(fileAbPath));
                return document;
            } else {
                throw ::Exception().jinit_Exception_1("Null Category");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                try {
                    categoryInterface.log_0();
                } catch (jcaught1v) {
                    local jcaught1 = ::jcatch(jcaught1v);
                    if (::jinstanceof(jcaught1, "Exception")) {
                        local e2 = jcaught1;
                    this.logUtil.put_4("Could Not Log Category", this, "getDoc", e);
                    } else {
                        throw jcaught1;
                    }
                }
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "getDoc", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: CategoryInterface
    function get_1_jo1(categoryInterface) {
        try {
            local document = this.getDoc_1(categoryInterface);
            local categoryNode = ::DomSearchHelper.getNode_2(::CategoryData.getInstance_0().NAME, document.getChildNodes_0());
            return this.addProperties_2(categoryInterface, categoryNode.getChildNodes_0());
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
    

    // jquirrel overload: Document
    function get_1_jo2(document) {
        try {
            local categoryNode = ::DomSearchHelper.getNode_2(::CategoryData.getInstance_0().NAME, document.getChildNodes_0());
            local loadedCategoryInterface = this.categoryFactoryInterface.getRootInstanceFromNode_1(categoryNode);
            return this.addProperties_2(loadedCategoryInterface, categoryNode.getChildNodes_0());
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }

    // Quirrel: Java overloads of get_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function get_1(jarg0) {
        if (::jquirreloverload([jarg0], "CategoryInterface")) return this.get_1_jo1(jarg0);
        return this.get_1_jo2(jarg0);
    }
    

    // jquirrel overload: CategoryInterface
    function getAll_1_jo1(categoryInterface) {
        try {
            local document = this.getDoc_1(categoryInterface);
            return this.getAll_1(document);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            } else {
                throw jcaught4;
            }
        }
    }
    

    // jquirrel overload: Document
    function getAll_1_jo2(document) {
        try {
            local categoryNode = ::DomSearchHelper.getNode_2(::CategoryData.getInstance_0().NAME, document.getChildNodes_0());
            local loadedCategoryInterface = this.categoryFactoryInterface.getRootInstanceFromNode_1(categoryNode);
            return this.addProperties_2(loadedCategoryInterface, categoryNode.getChildNodes_0());
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            } else {
                throw jcaught5;
            }
        }
    }

    // Quirrel: Java overloads of getAll_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getAll_1(jarg0) {
        if (::jquirreloverload([jarg0], "CategoryInterface")) return this.getAll_1_jo1(jarg0);
        return this.getAll_1_jo2(jarg0);
    }
    

    function getAll_2(parentCategoryInterface, categoryNodeList) {
        try {
            if ((categoryNodeList != null)) {
                for (local index = 0; (index < categoryNodeList.getLength_0()); index++) {
                    local categoryNode = categoryNodeList.item_1(index);
                    if (((categoryNode != null) && (::jcall(categoryNode.getNodeName_0(), "compareTo_1", ::CategoryData.getInstance_0().NAME) == 0))) {
                        local categoryInterface = this.categoryFactoryInterface.getInstance_3(parentCategoryInterface.getHierarchy_0().getRoot_0(), parentCategoryInterface, categoryNode);
                        parentCategoryInterface.addChild_1(categoryInterface);
                    }
                }
            }
            return parentCategoryInterface;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function addProperties_2(loadedCategoryInterface, categoryNodeList) {
        try {
            if ((categoryNodeList != null)) {
                for (local index = 0; (index < categoryNodeList.getLength_0()); index++) {
                    local categoryNode = categoryNodeList.item_1(index);
                    if (((categoryNode != null) && (::jcall(categoryNode.getNodeName_0(), "compareTo_1", ::CategoryData.getInstance_0().NAME) == 0))) {
                        local categoryPropertiesInterface = ::CategoryProperties().jinit_CategoryProperties_1(categoryNode);
                        loadedCategoryInterface.addChildProperty_1(categoryPropertiesInterface);
                    }
                }
            }
            return loadedCategoryInterface;
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            } else {
                throw jcaught7;
            }
        }
    }
}


