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

::CategoryPrivateTree <- class(::JObject) {
    static jclassname = "CategoryPrivateTree";
    static jpackage = "org.allbinary.data.tree.category";
    static jinterfaces = " ";
    logUtil = null;
    categoryFactoryInterface = null;

    function initFields_CategoryPrivateTree() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_CategoryPrivateTree_1(categoryFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryPrivateTree();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.START, this, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)");
        }
        this.categoryFactoryInterface = categoryFactoryInterface;
        return this;
    }
    

    function save_1(categoryInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
            this.logUtil.putF_3(("Saving Category File: " + ::jstr(categoryInterface.getFilePath_0())), this, "save()");
        }
        local document = ::CategoryComponent().jinit_CategoryComponent_1(categoryInterface).toXmlDoc_0();
        local cryptFileWriter = ::CryptFileWriter().jinit_CryptFileWriter_2(::CategoryData.getInstance_0().UNCRYPTED_EXTENSION, ::CategoryData.getInstance_0().ENCRYPTED_EXTENSION);
        cryptFileWriter.write_2(categoryInterface.getFilePath_0(), document);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
            this.logUtil.putF_3("end", this, "save()");
        }
    }
    

    function delete_1(categoryInterface) {
        if (categoryInterface.isLeaf_0()) {
            local categoryFile = ::AbFile.createAbFileFromAbPath_1(categoryInterface.getFilePath_0());
            if (categoryFile.delete_0()) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3(("Removed: " + ::jstr(categoryInterface.getFilePath_0())), this, "delete(CategoryInterface)");
                }
            }
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3("Not a leaf unable to remove", this, "delete(CategoryInterface)");
            }
        }
    }
}


