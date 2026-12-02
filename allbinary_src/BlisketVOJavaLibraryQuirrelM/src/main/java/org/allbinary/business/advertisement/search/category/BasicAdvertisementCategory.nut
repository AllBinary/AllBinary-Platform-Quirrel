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
// package org.allbinary.business.advertisement.search.category

::BasicAdvertisementCategory <- class(::JObject) {
    static jclassname = "BasicAdvertisementCategory";
    static jpackage = "org.allbinary.business.advertisement.search.category";
    static jinterfaces = " AdvertisementCategoryInterface ";
    categoryId = null;

    function initFields_BasicAdvertisementCategory() {
        ;
    }
    

    function jinit_BasicAdvertisementCategory_1(categoryId) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicAdvertisementCategory();
        this.categoryId = categoryId;
        return this;
    }
    

    function toString_0() {
        return this.categoryId;
    }
}


