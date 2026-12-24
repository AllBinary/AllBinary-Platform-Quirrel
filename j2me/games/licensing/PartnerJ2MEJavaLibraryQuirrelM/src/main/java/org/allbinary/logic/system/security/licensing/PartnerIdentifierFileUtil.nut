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
// package org.allbinary.logic.system.security.licensing

::PartnerIdentifierFileUtil <- class(::JObject) {
    static jclassname = "PartnerIdentifierFileUtil";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "PartnerIdentifierFileUtil"];
    logUtil = null;
    FILE_NAME = null;

    function initFields_PartnerIdentifierFileUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.FILE_NAME = "partner.txt";
    }

    function jinit_PartnerIdentifierFileUtil_0() {
        if (::PartnerIdentifierFileUtil.jclinitstate[0] != 3) ::jclinit(::PartnerIdentifierFileUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PartnerIdentifierFileUtil();
        return this;
    }
    function staticGet_instance() {
        if (::PartnerIdentifierFileUtil.jclinitstate[0] != 3) {
            ::jclinit(::PartnerIdentifierFileUtil);
            if (!("PartnerIdentifierFileUtil.instance" in ::jstatic)) {
                ::jstatic["PartnerIdentifierFileUtil.instance"] <- null;
                ::jstatic["PartnerIdentifierFileUtil.instance"] <- ::PartnerIdentifierFileUtil().jinit_PartnerIdentifierFileUtil_0();
            }
        }
        return ::jstatic["PartnerIdentifierFileUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::PartnerIdentifierFileUtil.jclinitstate[0] != 3) ::jclinit(::PartnerIdentifierFileUtil);
        ::jstatic["PartnerIdentifierFileUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PartnerIdentifierFileUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PartnerIdentifierFileUtil.staticGet_instance();
    }
    

    function get_0() {
        try {
            local resourceUtil = ::ResourceUtil.getInstance_0();
            local inputStream = ::jcall(resourceUtil, "getResourceAsStream_1", this.FILE_NAME);
            local inputStreamReader = ::InputStreamReader().jinit_InputStreamReader_1(inputStream);
            local chars = ::jnewarray(30, 0);
            local size = inputStreamReader.read_1(chars);
            local partnerString = ::StringUtil.getInstance_0().EMPTY_STRING;
            if ((size > 0)) {
                partnerString = ::jnewstring(chars, 0, size);
            }
            inputStreamReader.close_0();
            return partnerString;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET, e);
            return ::StringUtil.getInstance_0().NULL_STRING;
            } else {
                throw jcaught0;
            }
        }
    }
}


