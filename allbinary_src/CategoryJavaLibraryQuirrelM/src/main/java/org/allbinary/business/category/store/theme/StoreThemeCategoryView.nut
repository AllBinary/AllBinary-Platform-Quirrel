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

::StoreThemeCategoryView <- class(::CategoryView) {
    static jclassname = "StoreThemeCategoryView";
    static jpackage = "org.allbinary.business.category.store.theme";
    static jinterfaces = " DomNodeInterface ";

    function initFields_StoreThemeCategoryView() {
    }
    

    function jinit_StoreThemeCategoryView_1(categoryInterface) {
        ::CategoryView.jinit_CategoryView_1.call(this, categoryInterface);
        this.initFields_StoreThemeCategoryView();
        return this;
    }
    

    function toXmlNode_1(document) {
        local node = ::CategoryView.toXmlNode_1.call(this, document);
        local storeThemeCategoryInterface = this.getCategoryInterface_0();
        local themeValidationArray = storeThemeCategoryInterface.getThemes_0().toArray_0();
        ::Arrays.sort_2(themeValidationArray, ::ThemeComparator().jinit_ThemeComparator_0());
        local size = themeValidationArray.len();
        for (local index = 0; (index < size); index++) {
            local themeValidation = themeValidationArray[index];
            node.appendChild_1(themeValidation.toXmlNode_1(document));
        }
        return node;
    }
}


