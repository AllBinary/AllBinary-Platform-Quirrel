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
// package tags.generic

::GenericViewTag <- class(::TransformTag) {
    static jclassname = "GenericViewTag";
    static jpackage = "tags.generic";
    static jinterfaces = " ";
    logUtil = null;
    output = null;
    file = null;

    function initFields_GenericViewTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.output = null;
        this.file = null;
    }
    

    function jinit_GenericViewTag_0() {
        ::TransformTag.jinit_TransformTag_0.call(this);
        this.initFields_GenericViewTag();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function setOutput_1(value) {
        this.output = value;
        this.getPropertiesHashMap_0().put_2(::InputOutputTypeData.getInstance_0().NAME, this.output);
    }
    

    function setFile_1(value) {
        this.file = value;
        this.getPropertiesHashMap_0().put_2(::InputOutputTypeData.getInstance_0().FILE, this.file);
    }
}


