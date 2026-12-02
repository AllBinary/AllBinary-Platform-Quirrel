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

::StoreThemeCategoryPathView <- class(::CategoryView) {
    static jclassname = "StoreThemeCategoryPathView";
    static jpackage = "org.allbinary.business.category.store.theme";
    static jinterfaces = " DomNodeInterface ";

    function initFields_StoreThemeCategoryPathView() {
    }
    

    function jinit_StoreThemeCategoryPathView_1(categoryInterface) {
        ::CategoryView.jinit_CategoryView_1.call(this, categoryInterface);
        this.initFields_StoreThemeCategoryPathView();
        return this;
    }
    

    function toXmlNode_1(document) {
        local node = ::CategoryView.toXmlNode_1.call(this, document);
        local storeThemeCategoryInterface = this.getCategoryInterface_0();
        local themeArray = storeThemeCategoryInterface.getThemes_0().toArray_0();
        local size = themeArray.len();
        for (local i = 0; (i < size); i++) {
            local themeValidation = themeArray[i];
            local domNodeInterface = ::ThemePropertiesView().jinit_ThemePropertiesView_1(themeValidation);
            node.appendChild_1(domNodeInterface.toXmlNode_1(document));
        }
        return node;
    }
}


