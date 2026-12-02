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

::SpecialItemsTag <- class(::TableTag) {
    static jclassname = "SpecialItemsTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";

    function initFields_SpecialItemsTag() {
    }
    

    function jinit_SpecialItemsTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_SpecialItemsTag();
        this.setTagHelperFactory_1(::SpecialItemsHelperFactory().jinit_SpecialItemsHelperFactory_0());
        this.setTagRequestHelperFactory_1(::SpecialItemsRequestHelperFactory().jinit_SpecialItemsRequestHelperFactory_0());
        return this;
    }
}


