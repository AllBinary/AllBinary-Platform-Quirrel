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
// package admin.tags

::BasicOptionItemsTag <- class(::TableTag) {
    static jclassname = "BasicOptionItemsTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    propertiesHashMap = null;

    function initFields_BasicOptionItemsTag() {
        this.propertiesHashMap = null;
    }
    

    function jinit_BasicOptionItemsTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_BasicOptionItemsTag();
        this.setTagHelperFactory_1(::BasicOptionItemsHelperFactory().jinit_BasicOptionItemsHelperFactory_0());
        this.setTagRequestHelperFactory_1(::BasicOptionItemsRequestHelperFactory().jinit_BasicOptionItemsRequestHelperFactory_0());
        return this;
    }
}


