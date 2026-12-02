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
// package admin.taghelpers

::StoreFrontHelper <- class(::TagHelper) {
    static jclassname = "StoreFrontHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    storeFrontInterface = null;
    currentLocation = null;
    currentHomeLocation = null;

    function initFields_StoreFrontHelper() {
        this.storeFrontInterface = null;
        this.currentLocation = null;
        this.currentHomeLocation = null;
    }
    

    function jinit_StoreFrontHelper_2(hashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_StoreFrontHelper();
        local storeName = hashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        if ((storeName != null)) {
            this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
            this.currentLocation = ::Replace().jinit_Replace_2(::CommonSeps.getInstance_0().SPACE, "%20").all_1((this.storeFrontInterface.getCurrentHostName_0() + this.storeFrontInterface.getCurrentHostNamePath_0()));
            this.currentHomeLocation = ::Replace().jinit_Replace_2(::CommonSeps.getInstance_0().SPACE, "%20").all_1((this.storeFrontInterface.getCurrentHomeHostName_0() + this.storeFrontInterface.getCurrentHomeHostNamePath_0()));
        } else {
            local stringUtil = ::StringUtil.getInstance_0();
            this.storeFrontInterface = ::StoreFront().jinit_StoreFront_0();
            this.currentLocation = stringUtil.EMPTY_STRING;
            this.currentHomeLocation = stringUtil.EMPTY_STRING;
        }
        return this;
    }
    

    function getCurrentLocation_0() {
        return this.currentLocation;
    }
    

    function getCurrentHomeLocation_0() {
        return this.currentHomeLocation;
    }
}


