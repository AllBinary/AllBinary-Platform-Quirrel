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
// package org.allbinary.logic.communication.log.config.type

::LogConfigTypes <- class(::JObject) {
    static jclassname = "LogConfigTypes";
    static jpackage = "org.allbinary.logic.communication.log.config.type";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogConfigTypes"];

    function initFields_LogConfigTypes() {
    }
    function staticGet_JSP_ERROR_NO_FUNCTION() {
        if (!("LogConfigTypes.JSP_ERROR_NO_FUNCTION" in ::jstatic)) ::jstatic["LogConfigTypes.JSP_ERROR_NO_FUNCTION"] <- "in JSP Not In Function";
        return ::jstatic["LogConfigTypes.JSP_ERROR_NO_FUNCTION"];
    }
    function staticSet_JSP_ERROR_NO_FUNCTION(value) {
        if (::LogConfigTypes.jclinitstate[0] != 3) ::jclinit(::LogConfigTypes);
        ::jstatic["LogConfigTypes.JSP_ERROR_NO_FUNCTION"] <- value;
        return value;
    };
    function staticGet_LOGGING() {
        if (::LogConfigTypes.jclinitstate[0] != 3) {
            ::jclinit(::LogConfigTypes);
            if (!("LogConfigTypes.LOGGING" in ::jstatic)) {
                ::jstatic["LogConfigTypes.LOGGING"] <- null;
                ::jstatic["LogConfigTypes.LOGGING"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        }
        return ::jstatic["LogConfigTypes.LOGGING"];
    }
    function staticSet_LOGGING(value) {
        if (::LogConfigTypes.jclinitstate[0] != 3) ::jclinit(::LogConfigTypes);
        ::jstatic["LogConfigTypes.LOGGING"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogConfigTypes, ["JSP_ERROR_NO_FUNCTION", "LOGGING"]);
        {
        ::LogConfigTypes.init_0();
        }
    }
    
    

    function jinit_LogConfigTypes_0() {
        if (::LogConfigTypes.jclinitstate[0] != 3) ::jclinit(::LogConfigTypes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfigTypes();
        return this;
    }
    

    function init_0() {
        if (::LogConfigTypes.jclinitstate[0] != 3) ::jclinit(::LogConfigTypes);
        try {
            ::PreLogUtil.put_3("Initialize LogconfigTypes", "LogConfigTypes", "init()");
            ::LogConfigTypeFactory.getInstance_0();
            local loggingInitInfo = ::LoggingInitInfo().jinit_LoggingInitInfo_0();
            local logConfigTypeVector = loggingInitInfo.getTypeList_0();
            ::PreLogUtil.put_3(("Number Of Log Configs: " + ::jstr(loggingInitInfo.getNumberOfLogConfigs_0())), "LogConfigTypes", "init()");
            ::PreLogUtil.put_3(("Number Of Log Config Type Names: " + ::jstr(logConfigTypeVector.size_0())), "LogConfigTypes", "init()");
            ::LogConfigTypes.staticGet_LOGGING().addAllList_1(logConfigTypeVector);
            ::LogConfigTypes.staticGet_LOGGING().add_1(::LogConfigTypeFactory.getInstance_0().NETBEANS_MODULE);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putSE_4("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getInstance_1(node) {
        if (::LogConfigTypes.jclinitstate[0] != 3) ::jclinit(::LogConfigTypes);
        local nameValueNode = ::DomSearchHelper.getNode_2(::LogConfigTypeData.getInstance_0().NAME, node.getChildNodes_0());
        local name = ::DomNodeHelper.getTextNodeValue_1(nameValueNode);
        local descriptionValueNode = ::DomSearchHelper.getNodeNoThrow_2(::LogConfigTypeData.getInstance_0().DESCRIPTION, node.getChildNodes_0());
        if ((descriptionValueNode != null)) {
            local description = ::DomNodeHelper.getTextNodeValue_1(descriptionValueNode);
        }
        local availableLogConfigTypes = ::LogConfigType.staticGet_availableLogConfigTypes();
        local size = availableLogConfigTypes.size_0();
        local logConfigType = null;
        for (local index = 0; (index < size); index++) {
            logConfigType = availableLogConfigTypes.get_1(index);
            if ((::jcall(::jcall(logConfigType, "getName_0"), "compareTo_1", name) == 0)) {
                return logConfigType;
            }
        }
        throw ::Exception().jinit_Exception_1(("No Such LogConfigType: " + name));
    }
}


