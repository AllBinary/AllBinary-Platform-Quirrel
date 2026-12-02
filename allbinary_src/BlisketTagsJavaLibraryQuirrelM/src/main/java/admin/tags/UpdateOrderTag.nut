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

::UpdateOrderTag <- class(::TableTag) {
    static jclassname = "UpdateOrderTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";

    function initFields_UpdateOrderTag() {
    }
    

    function jinit_UpdateOrderTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_UpdateOrderTag();
        this.setTagHelperFactory_1(::UpdateOrderHelperFactory().jinit_UpdateOrderHelperFactory_0());
        this.setTagRequestHelperFactory_1(::UpdateOrderHelperFactory().jinit_UpdateOrderHelperFactory_0());
        return this;
    }
}


