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

::CategoryModifierTree <- class(::CategoryPrivateTree) {
    static jclassname = "CategoryModifierTree";
    static jpackage = "org.allbinary.data.tree.category";
    static jinterfaces = " CategoryModifierTreeInterface ";
    logUtil = null;
    commonStrings = null;
    directory = null;

    function initFields_CategoryModifierTree() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.directory = ::Directory.getInstance_0();
    }
    

    function jinit_CategoryModifierTree_1(categoryFactoryInterface) {
        ::CategoryPrivateTree.jinit_CategoryPrivateTree_1.call(this, categoryFactoryInterface);
        this.initFields_CategoryModifierTree();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)");
        }
        return this;
    }
    

    function insert_2(parentCategoryInterface, newChildCategoryInterface) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                this.logUtil.putF_3("Inserting", this, "insert()");
            }
            if (::jcall(parentCategoryInterface.isValid_0(), "booleanValue_0")) {
                parentCategoryInterface.addChild_1(newChildCategoryInterface);
                local directoryToBeCreatedAbPath = ::AbPath().jinit_AbPath_2((::jcall(newChildCategoryInterface.getRootFilePath_0(), "toString_0") + ::jcall(newChildCategoryInterface.getPath_0(), "toString_0")), ::StringUtil.getInstance_0().EMPTY_STRING);
                this.directory.create_1(directoryToBeCreatedAbPath);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                    this.logUtil.putF_3("Saving", this, "insert()");
                }
                this.save_1(parentCategoryInterface);
                this.save_1(newChildCategoryInterface);
            } else {
                throw ::Exception().jinit_Exception_1("Will Not Add Null Category");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "insert", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function delete_2(parentCategoryInterface, existingChildCategoryInterface) {
        try {
            if (::jcall(parentCategoryInterface.isValid_0(), "booleanValue_0")) {
                parentCategoryInterface.addChild_1(existingChildCategoryInterface);
                local directoryToBeDeletedAbPath = ::AbPath().jinit_AbPath_2((::jcall(existingChildCategoryInterface.getRootFilePath_0(), "toString_0") + ::jcall(existingChildCategoryInterface.getPath_0(), "toString_0")), ::StringUtil.getInstance_0().EMPTY_STRING);
                this.delete_1(existingChildCategoryInterface);
                parentCategoryInterface.removeChild_1(existingChildCategoryInterface);
                this.save_1(parentCategoryInterface);
                this.directory.remove_1(directoryToBeDeletedAbPath);
            } else {
                throw ::Exception().jinit_Exception_1("Will Not Add Null Category");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
}


