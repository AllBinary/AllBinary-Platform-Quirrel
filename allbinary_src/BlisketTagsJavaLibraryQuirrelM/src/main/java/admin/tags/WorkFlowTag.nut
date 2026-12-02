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

::WorkFlowTag <- class(::TableTag) {
    static jclassname = "WorkFlowTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";

    function initFields_WorkFlowTag() {
    }
    

    function jinit_WorkFlowTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_WorkFlowTag();
        this.setTagHelperFactory_1(::WorkFlowHelperFactory().jinit_WorkFlowHelperFactory_0());
        this.setTagRequestHelperFactory_1(::WorkFlowHelperFactory().jinit_WorkFlowHelperFactory_0());
        return this;
    }
}


