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
// package org.allbinary.input.automation.module

::DefaultListModelHelper <- class(::JObject) {
    static jclassname = "DefaultListModelHelper";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " ";
    defaultListModel = null;
    vector = null;

    function initFields_DefaultListModelHelper() {
        ;
        ;
    }
    

    function jinit_DefaultListModelHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DefaultListModelHelper();
        this.vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.defaultListModel = ::DefaultListModel().jinit_DefaultListModel_0();
        return this;
    }
    

    function initDefaultModelList_0() {
        this.defaultListModel = ::DefaultListModel().jinit_DefaultListModel_0();
        local size = this.vector.size_0();
        for (local index = 0; (index < size); index++) {
            local moduleName = this.vector.get_1(index);
            this.defaultListModel.addElement_1(moduleName);
        }
    }
    

    function getListModel_0() {
        return this.defaultListModel;
    }
    

    function add_1(string) {
        this.vector.add_1(string);
    }
    

    function remove_1(string) {
        this.vector.remove_1(string);
    }
}


