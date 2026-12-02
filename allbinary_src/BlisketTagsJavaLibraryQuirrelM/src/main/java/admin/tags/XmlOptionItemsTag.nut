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

::XmlOptionItemsTag <- class(::TableTag) {
    static jclassname = "XmlOptionItemsTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";

    function initFields_XmlOptionItemsTag() {
    }
    

    function jinit_XmlOptionItemsTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_XmlOptionItemsTag();
        this.setTagHelperFactory_1(::XmlOptionItemsHelperFactory().jinit_XmlOptionItemsHelperFactory_0());
        this.setTagRequestHelperFactory_1(::XmlOptionItemsRequestHelperFactory().jinit_XmlOptionItemsRequestHelperFactory_0());
        return this;
    }
}


