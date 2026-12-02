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

::CategoryView <- class(::JObject) {
    static jclassname = "CategoryView";
    static jpackage = "org.allbinary.business.category";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    categoryInterface = null;

    function initFields_CategoryView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_CategoryView_1(categoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryView();
        this.categoryInterface = categoryInterface;
        return this;
    }
    

    function getCategoryInterface_0() {
        return this.categoryInterface;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::CategoryData.getInstance_0().NAME);
        local childCategoryVector = this.categoryInterface.getChildNodes_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(("Number Of Children: " + ::jstr(childCategoryVector.size_0())), this, "toXmlNode");
        }
        local size = childCategoryVector.size_0();
        for (local i = 0; (i < size); i++) {
            local anyType = childCategoryVector.get_1(i);
            local categoryPropertiesInterface = null;
            if (::InterfaceUtil.isImplemented_2("CategoryPropertiesInterface", anyType)) {
                categoryPropertiesInterface = anyType;
            } else if (::InterfaceUtil.isImplemented_2("CategoryInterface", anyType)) {
                local categoryInterface = anyType;
                categoryPropertiesInterface = categoryInterface.getProperties_0();
            } else {
                local isImpl = ::InterfaceUtil.viewAll_2(::jgetclass(anyType), ::CommonSeps.getInstance_0().NEW_LINE);
                throw ::Exception().jinit_Exception_1((("CategoryView found unknown object.\n" + "Show Testing:") + isImpl));
            }
            local childCategoryNode = ::CategoryPropertiesView().jinit_CategoryPropertiesView_1(categoryPropertiesInterface).toXmlNode_1(document);
            node.appendChild_1(childCategoryNode);
        }
        return node;
    }
}


