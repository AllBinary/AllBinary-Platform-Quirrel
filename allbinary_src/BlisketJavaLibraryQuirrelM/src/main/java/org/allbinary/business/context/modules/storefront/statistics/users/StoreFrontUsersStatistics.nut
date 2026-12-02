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
// package org.allbinary.business.context.modules.storefront.statistics.users

::StoreFrontUsersStatistics <- class(::JObject) {
    static jclassname = "StoreFrontUsersStatistics";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.users";
    static jinterfaces = " StoreFrontUsersStatisticsInterface ";
    totalNumberOfUsers = null;
    totalUsersByRoleHashMap = null;

    function initFields_StoreFrontUsersStatistics() {
        ;
        ;
    }
    

    function jinit_StoreFrontUsersStatistics_1(storeFrontInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontUsersStatistics();
        this.totalUsersByRoleHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local userEntityInterface = ::UserEntityFactory.getInstance_0();
        local userVector = userEntityInterface.getCustomers_0();
        this.totalNumberOfUsers = userVector.size_0();
        local size = userVector.size_0();
        for (local index = 0; (index < size); index++) {
            local userInterface = userVector.get_1(index);
            local nextUserRole = userInterface.getRole_0();
            local currentNumberOfUsersForRole = this.getNewTotal_1(nextUserRole);
            this.totalUsersByRoleHashMap.put_2(nextUserRole, currentNumberOfUsersForRole);
        }
        return this;
    }
    

    function getNewTotal_1(userRole) {
        local numberOfUsersForRoleLong = this.totalUsersByRoleHashMap.get_1(userRole);
        if ((numberOfUsersForRoleLong == null)) {
            numberOfUsersForRoleLong = 0;
        }
        return (::jcall(numberOfUsersForRoleLong, "longValue_0") + 1);
    }
    

    function getNumberOfUsers_0() {
        return this.totalNumberOfUsers;
    }
    

    function getNumberOfUsersByRole_1(role) {
        local totalForRole = this.totalUsersByRoleHashMap.get_1(role);
        return totalForRole;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::StoreFrontUsersStatisticsData.getInstance_0().NUMBEROFUSERS, ::jcall(this.getNumberOfUsers_0(), "toString_0"));
        local setOfUserRoles = this.totalUsersByRoleHashMap.keySet_0();
        local nextUserRole = null;
        local userRoleArray = setOfUserRoles.toArray_0();
        local size = userRoleArray.len();
        for (local index = 0; (index < size); index++) {
            nextUserRole = userRoleArray[index];
            local totalForRole = this.totalUsersByRoleHashMap.get_1(nextUserRole);
            hashMap.put_2(::jcall(nextUserRole, "toString_0"), ::jcall(totalForRole, "toString_0"));
        }
        return hashMap;
    }
    

    function toVector_0() {
        return null;
    }
    

    function getKey_0() {
        return null;
    }
}


