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

::InitTag <- class(::TableTag) {
    static jclassname = "InitTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";

    function initFields_InitTag() {
    }
    

    function jinit_InitTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_InitTag();
        this.setTagHelperFactory_1(::InitHelperFactory().jinit_InitHelperFactory_0());
        this.setTagRequestHelperFactory_1(::InitHelperFactory().jinit_InitHelperFactory_0());
        return this;
    }
}


