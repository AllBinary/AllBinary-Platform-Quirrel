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
// package tags

::HelperTag <- class(::PropertiesTag) {
    static jclassname = "HelperTag";
    static jpackage = "tags";
    static jinterfaces = " ";
    logUtil = null;
    tagHelperFactoryInterface = null;
    anyType = null;

    function initFields_HelperTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.anyType = null;
    }
    

    function jinit_HelperTag_1(tagHelperFactoryInterface) {
        ::PropertiesTag.jinit_PropertiesTag_0.call(this);
        this.initFields_HelperTag();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        this.tagHelperFactoryInterface = tagHelperFactoryInterface;
        return this;
    }
    

    function setHelper_0() {
        if ((this.anyType == null)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3(("Creating TagHelper with: \n" + ::jcall(this.getPropertiesHashMap_0(), "toString_0")), this, "doStartTag");
            }
            this.anyType = this.tagHelperFactoryInterface.getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
        }
    }
    

    function getHelper_0() {
        return this.anyType;
    }
    

    function doEndTag_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3("Tag Ended", this, "doEndTag");
        }
        this.anyType = null;
        return ::PropertiesTag.doEndTag_0.call(this);
    }
}


