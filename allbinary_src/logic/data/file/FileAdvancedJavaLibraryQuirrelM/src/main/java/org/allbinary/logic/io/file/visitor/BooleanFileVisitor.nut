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
// package org.allbinary.logic.io.file.visitor

::BooleanFileVisitor <- class(::JObject) {
    static jclassname = "BooleanFileVisitor";
    static jpackage = "org.allbinary.logic.io.file.visitor";
    static jinterfaces = " VisitorInterface ";
    commonStrings = null;
    filterStringBasicArrayList = null;

    function initFields_BooleanFileVisitor() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.filterStringBasicArrayList = null;
    }
    

    function jinit_BooleanFileVisitor_1(filterStringBasicArrayList) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BooleanFileVisitor();
        this.setFilterStringBasicArrayList_1(filterStringBasicArrayList);
        ::PreLogUtil.put_3(("Filter BasicArrayList: " + ::jcall(this.getFilterStringBasicArrayList_0(), "toString_0")), this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    // jquirrel overload: Any
    function visit_1_jo1(anyType) {
        return this.visit_1(anyType);
    }
    

    // jquirrel overload: AbFile
    function visit_1_jo2(file) {
        local list = this.getFilterStringBasicArrayList_0();
        local size = list.size_0();
        local nextFileFilterString = null;
        for (local index = 0; (index < size); index++) {
            nextFileFilterString = list.get_1(index);
            if (::jcall(this.visit_2(file, nextFileFilterString), "booleanValue_0")) {
                return true;
            }
        }
        return false;
    }

    // Quirrel: Java overloads of visit_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function visit_1(jarg0) {
        if (::jquirreloverload([jarg0], "Any")) return this.visit_1_jo1(jarg0);
        return this.visit_1_jo2(jarg0);
    }
    

    function getFilterStringBasicArrayList_0() {
        return this.filterStringBasicArrayList;
    }
    

    function setFilterStringBasicArrayList_1(filterStringBasicArrayList) {
        this.filterStringBasicArrayList = filterStringBasicArrayList;
    }
    

    function visit_2(file, fileNameString) {
        return false;
    }
}


