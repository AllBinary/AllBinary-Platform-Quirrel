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

::CategoriesView <- class(::JObject) {
    static jclassname = "CategoriesView";
    static jpackage = "org.allbinary.business.category";
    static jinterfaces = " DomNodeInterface ";
    categoryInterface = null;

    function initFields_CategoriesView() {
        ;
    }
    

    function jinit_CategoriesView_1(categoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoriesView();
        this.categoryInterface = categoryInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        local node = ::CategoryView().jinit_CategoryView_1(this.categoryInterface).toXmlNode_1(document);
        local childArray = this.categoryInterface.getChildNodes_0().toArray_0();
        local size = childArray.len();
        for (local i = 0; (i < size); i++) {
            local childCategoryInterface = childArray[i];
            local childCategoryNode = ::CategoriesView().jinit_CategoriesView_1(childCategoryInterface).toXmlNode_1(document);
            node.appendChild_1(childCategoryNode);
        }
        return node;
    }
}


