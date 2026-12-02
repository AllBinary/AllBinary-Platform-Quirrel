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

::CategoryPropertiesView <- class(::JObject) {
    static jclassname = "CategoryPropertiesView";
    static jpackage = "org.allbinary.business.category.properties";
    static jinterfaces = " DomNodeInterface ";
    categoryPropertiesInterface = null;

    function initFields_CategoryPropertiesView() {
        ;
    }
    

    function jinit_CategoryPropertiesView_1(categoryPropertiesInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryPropertiesView();
        this.categoryPropertiesInterface = categoryPropertiesInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        local categoryNode = document.createElement_1(::CategoryData.getInstance_0().NAME);
        local newCategoryNode = categoryNode;
        newCategoryNode.setAttribute_2(::CategoryData.getInstance_0().LABEL, this.categoryPropertiesInterface.getValue_0());
        return categoryNode;
    }
}


