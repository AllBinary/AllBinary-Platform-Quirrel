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
// package org.allbinary.business.category.store.theme

::StoreThemeCategoriesView <- class(::JObject) {
    static jclassname = "StoreThemeCategoriesView";
    static jpackage = "org.allbinary.business.category.store.theme";
    static jinterfaces = " DomNodeInterface ";
    categoryInterface = null;

    function initFields_StoreThemeCategoriesView() {
        ;
    }
    

    function jinit_StoreThemeCategoriesView_1(categoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreThemeCategoriesView();
        this.categoryInterface = categoryInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        local node = ::StoreThemeCategoryView().jinit_StoreThemeCategoryView_1(this.categoryInterface).toXmlNode_1(document);
        local childArray = this.categoryInterface.getChildNodes_0().toArray_0();
        local size = childArray.len();
        for (local i = 0; (i < size); i++) {
            local childCategoryInterface = childArray[i];
            local childCategoryNode = ::StoreThemeCategoriesView().jinit_StoreThemeCategoriesView_1(childCategoryInterface).toXmlNode_1(document);
            node.appendChild_1(childCategoryNode);
        }
        return node;
    }
}


