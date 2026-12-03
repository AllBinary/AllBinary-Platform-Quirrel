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
// package org.allbinary.business.category.hierarchy

::CategoryHierarchy <- class(::JObject) {
    static jclassname = "CategoryHierarchy";
    static jpackage = "org.allbinary.business.category.hierarchy";
    static jinterfaces = " CategoryHierarchyInterface ";
    rootCategoryInterface = null;
    parentCategoryInterface = null;
    level = 0;

    function initFields_CategoryHierarchy() {
        this.rootCategoryInterface = null;
        this.parentCategoryInterface = null;
        ;
    }
    

    function jinit_CategoryHierarchy_2(rootCategoryInterface, parentCategoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryHierarchy();
        this.level = 0;
        this.setRoot_1(rootCategoryInterface);
        this.setParent_1(parentCategoryInterface);
        return this;
    }
    

    // jquirrel overload: CategoryInterface CategoryInterface int
    function jinit_CategoryHierarchy_3_jo1(rootCategoryInterface, parentCategoryInterface, level) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryHierarchy();
        this.level = level;
        this.setRoot_1(rootCategoryInterface);
        this.setParent_1(parentCategoryInterface);
        return this;
    }
    

    // jquirrel overload: CategoryInterface CategoryInterface HashMap
    function jinit_CategoryHierarchy_3_jo2(rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryHierarchy();
        local levelString = ::StringUtil.getInstance_0().getNonNull_1(categoryPropertiesHashMap.get_1(::CategoryData.getInstance_0().LEVEL));
        this.level = ::jcall(::Integer.valueOf_1(levelString), "intValue_0");
        this.setRoot_1(rootCategoryInterface);
        this.setParent_1(parentCategoryInterface);
        return this;
    }

    // Quirrel: Java overloads of jinit_CategoryHierarchy_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_CategoryHierarchy_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "CategoryInterface CategoryInterface int")) return this.jinit_CategoryHierarchy_3_jo1(jarg0, jarg1, jarg2);
        return this.jinit_CategoryHierarchy_3_jo2(jarg0, jarg1, jarg2);
    }
    

    function getLevel_0() {
        return this.level;
    }
    

    function getLevelString_0() {
        return ::Integer.toString_1(this.level);
    }
    

    function setLevel_1(level) {
        this.level = level;
    }
    

    function setParent_1(categoryInterface) {
        this.parentCategoryInterface = categoryInterface;
    }
    

    function setRoot_1(categoryInterface) {
        this.rootCategoryInterface = categoryInterface;
    }
    

    function getRoot_0() {
        return this.rootCategoryInterface;
    }
    

    function getParent_0() {
        return this.parentCategoryInterface;
    }
}


