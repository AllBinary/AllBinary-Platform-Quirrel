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
// package org.allbinary.logic.communication.java.vm.stats

::JvmStatisticsView <- class(::JvmStatisticsMapping) {
    static jclassname = "JvmStatisticsView";
    static jpackage = "org.allbinary.logic.communication.java.vm.stats";
    static jinterfaces = " DomNodeInterface ";

    function initFields_JvmStatisticsView() {
    }
    

    function jinit_JvmStatisticsView_0() {
        ::JvmStatisticsMapping.jinit_JvmStatisticsMapping_0.call(this);
        this.initFields_JvmStatisticsView();
        return this;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.toHashMap_0();
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::JvmStatisticsData.staticGet_NAME(), hashMap);
        return node;
    }
}


