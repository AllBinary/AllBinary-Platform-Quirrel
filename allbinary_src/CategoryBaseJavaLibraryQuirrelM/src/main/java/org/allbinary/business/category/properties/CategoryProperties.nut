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
// package org.allbinary.business.category.properties

::CategoryProperties <- class(::JObject) {
    static jclassname = "CategoryProperties";
    static jpackage = "org.allbinary.business.category.properties";
    static jinterfaces = " CategoryPropertiesInterface ";
    logUtil = null;
    category = null;

    function initFields_CategoryProperties() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    function staticGet_MAXDEPTH() {
        if (!("CategoryProperties.MAXDEPTH" in ::jstatic)) {
            ::jstatic["CategoryProperties.MAXDEPTH"] <- 0;
            ::jstatic["CategoryProperties.MAXDEPTH"] <- 100;
        }
        return ::jstatic["CategoryProperties.MAXDEPTH"];
    }
    function staticSet_MAXDEPTH(value) {
        ::jstatic["CategoryProperties.MAXDEPTH"] <- value;
        return value;
    };
    

    // jquirrel overload: String
    function jinit_CategoryProperties_1_jo1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryProperties();
        this.category = name;
        return this;
    }
    

    // jquirrel overload: Node
    function jinit_CategoryProperties_1_jo2(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryProperties();
        this.category = ::CategoryUtil.getNameFromNode_1(node);
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_CategoryProperties_1_jo3(categoryPropertiesHashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryProperties();
        this.category = ::jnewstring(categoryPropertiesHashMap.get_1(::CategoryData.getInstance_0().NAME));
        return this;
    }

    // Quirrel: Java overloads of jinit_CategoryProperties_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_CategoryProperties_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.jinit_CategoryProperties_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_CategoryProperties_1_jo2(jarg0);
        return this.jinit_CategoryProperties_1_jo3(jarg0);
    }
    

    function isRealRoot_0() {
        return false;
    }
    

    function isRoot_0() {
        return false;
    }
    

    function getKey_0() {
        return this.getValue_0();
    }
    

    function getValue_0() {
        return this.category;
    }
    

    function getPath_1(categoryHierarchyInterface) {
        local abPathData = ::AbPathData.getInstance_0();
        local pathStringBuffer = ::StringMaker().jinit_StringMaker_0();
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local nextParentCategoryInterface = categoryHierarchyInterface.getParent_0();
        if ((this != nextParentCategoryInterface.getProperties_0())) {
            local depthIndex = 0;
            while ((nextParentCategoryInterface != null)) {
                if (nextParentCategoryInterface.getProperties_0().isRealRoot_0()) {
                    break;
                }
                if (nextParentCategoryInterface.getProperties_0().isRoot_0()) {
                    list.addAt_2(0, ::jcall(nextParentCategoryInterface.getPath_0(), "toString_0"));
                } else {
                    pathStringBuffer.delete_2(0, ::jcall(pathStringBuffer, "length_0"));
                    list.addAt_2(0, ::jcall(pathStringBuffer.append_1(abPathData.SEPARATOR).append_1(nextParentCategoryInterface.getProperties_0().getValue_0()), "toString_0"));
                }
                if ((nextParentCategoryInterface == nextParentCategoryInterface.getHierarchy_0().getParent_0())) {
                    break;
                }
                nextParentCategoryInterface = nextParentCategoryInterface.getHierarchy_0().getParent_0();
                depthIndex += (depthIndex != 2147483647 ? 1 : -4294967295);
                if ((depthIndex > ::CategoryProperties.staticGet_MAXDEPTH())) {
                    throw ::Exception().jinit_Exception_1("Probably Major Error");
                }
            }
        }
        pathStringBuffer.delete_2(0, ::jcall(pathStringBuffer, "length_0"));
        pathStringBuffer.append_1(abPathData.SEPARATOR).append_1(this.getValue_0());
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            pathStringBuffer.append_1(list.get_1(index));
        }
        pathStringBuffer.append_1(abPathData.SEPARATOR);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(("path = " + ::jcall(pathStringBuffer, "toString_0")), this, "getPath");
        }
        return ::AbPath().jinit_AbPath_2(::jcall(pathStringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function getFileName_0() {
        return ((::jstr(this.getValue_0()) + ::AbPathData.getInstance_0().EXTENSION_SEP) + ::CategoryData.getInstance_0().UNCRYPTED_EXTENSION);
    }
    

    function getWebAppPath_0() {
        throw ::Exception().jinit_Exception_1("Not Root");
    }
    

    function setValue_1(value) {
        this.category = value;
    }
    

    function isValid_0() {
        local returnBoolean = false;
        if (::StringValidationUtil.getInstance_0().isValidRequired_3(this.category, 1, ::AbSqlData.staticGet_MAXSTRING())) {
            returnBoolean = true;
        }
        return returnBoolean;
    }
    

    function toHashMap_0() {
        local categoryHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        categoryHashMap.put_2(::CategoryData.getInstance_0().NAME, this.category);
        return categoryHashMap;
    }
    

    function toVector_0() {
        local categoryVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        categoryVector.add_1(this.category);
        return categoryVector;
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
}


