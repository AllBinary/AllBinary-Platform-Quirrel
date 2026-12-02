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
// package tags.transform.info

::TransformInfoTableTag <- class(::TableTag) {
    static jclassname = "TransformInfoTableTag";
    static jpackage = "tags.transform.info";
    static jinterfaces = " ";

    function initFields_TransformInfoTableTag() {
    }
    

    function jinit_TransformInfoTableTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_TransformInfoTableTag();
        this.setTagHelperFactory_1(::TransformInfoHelperFactory().jinit_TransformInfoHelperFactory_0());
        return this;
    }
}


