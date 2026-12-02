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

::Category <- class(::JObject) {
    static jclassname = "Category";
    static jpackage = "org.allbinary.business.category";
    static jinterfaces = " CategoryInterface ";
    logUtil = null;
    commonStrings = null;
    categoryHierarchyInterface = null;
    categoryPropertiesInterface = null;
    childCategoryVector = null;
    typeVector = null;
    PROPERTIES = null;
    CATEGORY = null;

    function initFields_Category() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        this.childCategoryVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.typeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.PROPERTIES = 1;
        this.CATEGORY = 0;
    }
    function staticGet_NOT_ROOT() {
        if (!("Category.NOT_ROOT" in ::jstatic)) {
            ::jstatic["Category.NOT_ROOT"] <- null;
            ::jstatic["Category.NOT_ROOT"] <- "This is not the root so it has no file path.";
        }
        return ::jstatic["Category.NOT_ROOT"];
    }
    function staticSet_NOT_ROOT(value) {
        ::jstatic["Category.NOT_ROOT"] <- value;
        return value;
    };
    

    function jinit_Category_1(categoryPropertiesFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Category();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, "Category(CategoryPropertiesFactoryInterface)");
        }
        this.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance_0();
        this.categoryHierarchyInterface = ::CategoryHierarchy().jinit_CategoryHierarchy_2(this, this);
        this.log_0();
        return this;
    }
    

    function jinit_Category_2(categoryPropertiesFactoryInterface, level) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Category();
        this.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance_0();
        this.categoryHierarchyInterface = ::CategoryHierarchy().jinit_CategoryHierarchy_3(this, this, level);
        this.log_0();
        return this;
    }
    

    function jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Category();
        this.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance_0();
        this.categoryHierarchyInterface = ::CategoryHierarchy().jinit_CategoryHierarchy_2(rootCategoryInterface, parentCategoryInterface);
        this.log_0();
        return this;
    }
    

    function getKey_0() {
        return this.categoryPropertiesInterface.getKey_0();
    }
    

    function getRootFilePath_0() {
        local rootAbPath = ::AbPath().jinit_AbPath_2(::Category.staticGet_NOT_ROOT(), ::StringUtil.getInstance_0().EMPTY_STRING);
        local categoryInterface = this.categoryHierarchyInterface.getRoot_0();
        if (categoryInterface.getProperties_0().isRoot_0()) {
            local rootCategoryPropertiesInterface = categoryInterface.getProperties_0();
            rootAbPath = rootCategoryPropertiesInterface.getRootFilePath_0();
        }
        return rootAbPath;
    }
    

    function getFilePath_0() {
        return ::AbPath().jinit_AbPath_2((::jcall(this.getRootFilePath_0(), "toString_0") + ::jcall(this.getProperties_0().getPath_1(this.getHierarchy_0()), "toString_0")), this.getProperties_0().getFileName_0());
    }
    

    function getWebAppPath_0() {
        local categoryInterface = this.categoryHierarchyInterface.getRoot_0();
        return categoryInterface.getProperties_0().getWebAppPath_0();
    }
    

    function getPath_0() {
        return this.categoryPropertiesInterface.getPath_1(this.categoryHierarchyInterface);
    }
    

    function addChildProperty_1(categoryPropertiesInterface) {
        this.typeVector.add_1(this.PROPERTIES);
        return this.childCategoryVector.add_1(categoryPropertiesInterface);
    }
    

    function addChild_1(categoryInterface) {
        this.removeDuplicateChild_1(categoryInterface);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3("adding", this, "addChild");
        }
        local childCategoryHierarchyInterface = categoryInterface.getHierarchy_0();
        childCategoryHierarchyInterface.setParent_1(this);
        childCategoryHierarchyInterface.setRoot_1(this.getHierarchy_0().getRoot_0());
        categoryInterface.setHierarchy_1(childCategoryHierarchyInterface);
        this.typeVector.add_1(this.CATEGORY);
        return this.childCategoryVector.add_1(categoryInterface);
    }
    

    function getChildNodes_0() {
        return this.childCategoryVector;
    }
    

    function removeChild_1(categoryInterface) {
        local removalVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local bool_return = false;
        local size = this.childCategoryVector.size_0();
        for (local index = 0; (index < size); index++) {
            if ((this.CATEGORY == this.typeVector.get_1(index))) {
                local anyType = this.childCategoryVector.get_1(index);
                local currentCategoryInterface = anyType;
                if ((::jcall(currentCategoryInterface.getProperties_0().getValue_0(), "compareTo_1", categoryInterface.getProperties_0().getValue_0()) == 0)) {
                    removalVector.add_1(currentCategoryInterface);
                    bool_return = true;
                }
            }
        }
        this.removal_1(removalVector);
        return bool_return;
    }
    

    function removal_1(removalVector) {
        local removalSize = removalVector.size_0();
        for (local index = 0; (index < removalSize); index++) {
            local anyType = removalVector.get_1(index);
            local objectIndex = ::jcall(this.childCategoryVector, "indexOf_1", anyType);
            this.typeVector.remove_1(objectIndex);
            this.childCategoryVector.remove_1(objectIndex);
        }
    }
    

    function removeDuplicateChild_1(categoryInterface) {
        local removalVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local bool_return = false;
        local size = this.childCategoryVector.size_0();
        for (local index = 0; (index < size); index++) {
            local anyType = this.childCategoryVector.get_1(index);
            if ((this.PROPERTIES == this.typeVector.get_1(index))) {
                local categoryPropertiesInterface = anyType;
                if ((::jcall(categoryInterface.getProperties_0().getValue_0(), "compareTo_1", categoryPropertiesInterface.getValue_0()) == 0)) {
                    removalVector.add_1(categoryPropertiesInterface);
                    bool_return = true;
                    break;
                }
            } else if ((this.CATEGORY == this.typeVector.get_1(index))) {
                local existingCategoryInterface = anyType;
                local categoryPropertiesInterface = existingCategoryInterface.getProperties_0();
                if ((::jcall(categoryInterface.getProperties_0().getValue_0(), "compareTo_1", categoryPropertiesInterface.getValue_0()) == 0)) {
                    removalVector.add_1(existingCategoryInterface);
                    bool_return = true;
                    break;
                }
            }
        }
        this.removal_1(removalVector);
        return bool_return;
    }
    

    function isLeaf_0() {
        if ((this.childCategoryVector == null)) {
            throw ::Exception().jinit_Exception_1("Category Error");
        }
        if ((this.childCategoryVector.size_0() == 0)) {
            return true;
        } else {
            return false;
        }
    }
    

    function getProperties_0() {
        return this.categoryPropertiesInterface;
    }
    

    function setProperties_1(categoryPropertiesInterface) {
        this.categoryPropertiesInterface = categoryPropertiesInterface;
    }
    

    function getHierarchy_0() {
        return this.categoryHierarchyInterface;
    }
    

    function setHierarchy_1(categoryHierarchyInterface) {
        this.categoryHierarchyInterface = categoryHierarchyInterface;
    }
    

    function isValid_0() {
        if (!::jcall(this.categoryPropertiesInterface.isValid_0(), "booleanValue_0")) {
            return false;
        }
        local size = this.childCategoryVector.size_0();
        for (local index = 0; (index < size); index++) {
            local anyType = this.childCategoryVector.get_1(index);
            if ((this.PROPERTIES == this.typeVector.get_1(index))) {
                local categoryPropertiesInterface = anyType;
                if (!::jcall(categoryPropertiesInterface.isValid_0(), "booleanValue_0")) {
                    return false;
                }
            } else if ((this.CATEGORY == this.typeVector.get_1(index))) {
                local categoryInterface = anyType;
                if (!::jcall(categoryInterface.isValid_0(), "booleanValue_0")) {
                    return false;
                }
            }
        }
        return true;
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function validationInfo_0() {
        return null;
    }
    

    function toHashMap_0() {
        local categoryHashMap = this.categoryPropertiesInterface.toHashMap_0();
        return categoryHashMap;
    }
    

    function toVector_0() {
        local categoryVector = this.categoryPropertiesInterface.toVector_0();
        categoryVector.add_1(this.childCategoryVector);
        return categoryVector;
    }
    

    function log_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Category Name: ");
            stringBuffer.append_1(this.categoryPropertiesInterface.getValue_0());
            stringBuffer.append_1("\nPath = ");
            stringBuffer.append_1(::jcall(this.getPath_0(), "toString_0"));
            stringBuffer.append_1("\nFile Path: ");
            stringBuffer.append_1(::jcall(this.getFilePath_0(), "toString_0"));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "log()");
        }
    }
}


