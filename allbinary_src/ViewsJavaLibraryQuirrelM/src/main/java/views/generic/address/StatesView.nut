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
// package views.generic.address

::StatesView <- class(::JObject) {
    static jclassname = "StatesView";
    static jpackage = "views.generic.address";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;

    function initFields_StatesView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_StatesView_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StatesView();
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local node = document.createElement_1(::StreetAddressData.staticGet_STATES());
            local statesFile = ((::URLGLOBALS.getMainPath_0() + ::FREEBLISKET_PATH_GLOBALS.getInstance_0().LINEDATAPATH) + "states.txt");
            local lineReader = ::LineReader().jinit_LineReader_1(statesFile);
            while (lineReader.hasNext_0()) {
                local option = lineReader.next_0();
                node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::StreetAddressData.staticGet_STATE(), option));
            }
            return node;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


