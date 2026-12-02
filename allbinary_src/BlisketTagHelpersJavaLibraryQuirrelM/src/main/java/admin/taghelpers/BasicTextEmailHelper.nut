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

::BasicTextEmailHelper <- class(::TagHelper) {
    static jclassname = "BasicTextEmailHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    abeClientInformation = null;
    hashMap = null;
    pageContext = null;

    function initFields_BasicTextEmailHelper() {
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
        ;
    }
    

    function jinit_BasicTextEmailHelper_2(hashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_BasicTextEmailHelper();
        this.pageContext = pageContext;
        this.hashMap = hashMap;
        return this;
    }
    

    function send_0() {
        local adminEmailSubject = this.hashMap.get_1("Subject");
        local adminEmailTextBody = this.hashMap.get_1("Body");
        local adminBasicEmailInfo = ::AdminEmailInfo().jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody);
        local adminEmailInfo = ::EmailInfo().jinit_EmailInfo_1(adminBasicEmailInfo);
        local adminUserEmailEventHandler = ::AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.abeClientInformation, ::UserEmailEventNameData.staticGet_INSTALLER());
        adminUserEmailEventHandler.receiveEmailInfo_2(::UserEmailEventNameData.staticGet_INSTALLER(), adminEmailInfo);
    }
}


