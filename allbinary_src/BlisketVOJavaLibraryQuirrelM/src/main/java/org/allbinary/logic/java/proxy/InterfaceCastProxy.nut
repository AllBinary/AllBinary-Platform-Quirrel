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
// package org.allbinary.logic.java.proxy

::InterfaceCastProxy <- class(::JObject) {
    static jclassname = "InterfaceCastProxy";
    static jpackage = "org.allbinary.logic.java.proxy";
    static jinterfaces = " InvocationHandler ";
    anyType = null;

    function initFields_InterfaceCastProxy() {
        ;
    }
    

    function jinit_InterfaceCastProxy_1(anyType) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InterfaceCastProxy();
        this.anyType = anyType;
        return this;
    }
    

    function newInstance_1(anyType) {
        return ::Proxy.newProxyInstance_3(::jcall(::jgetclass(anyType), "getClassLoader_0"), ::jgetclass(anyType).getInterfaces_0(), ::InterfaceCastProxy().jinit_InterfaceCastProxy_1(anyType));
    }
    

    function invoke_3(proxyObject, proxyMethod, proxyArgs) {
        local methodName = ::jcall(proxyMethod, "getName_0");
        local realMethod = ::jgetclass(this.anyType).getMethod_2(methodName, proxyMethod.getParameterTypes_0());
        if (!realMethod.isAccessible_0()) {
            realMethod.setAccessible_1(true);
        }
        return proxyMethod.invoke_2(this.anyType, proxyArgs);
    }
}


