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
// package org.allbinary.logic.communication.sql.connection.pool

::SqlConnectionPool <- class(::JObject) {
    static jclassname = "SqlConnectionPool";
    static jpackage = "org.allbinary.logic.communication.sql.connection.pool";
    static jinterfaces = " ";
    static jclinitstate = [0, "SqlConnectionPool"];
    logUtil = null;
    stdUtil = null;
    connectionHashMap = null;
    FIRST_NEW_CONNECTION_CREATED = null;
    FIRST = null;
    NEW_CONNECTION_FOR = null;
    CREATED = null;
    NUMBER_OF_SQL_CONNECTIONS_FOR = null;
    NUMBER_OF_SQL_CONNECTION_VECTORS = null;
    IS = null;
    CONNECTION_ALLREADY_CLOSED = null;
    METHOD_GET = null;
    METHOD_ADD = null;

    function initFields_SqlConnectionPool() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.stdUtil = ::StdUtil.getInstance_0();
        this.connectionHashMap = null;
        this.FIRST_NEW_CONNECTION_CREATED = "First New Connection Created: ";
        this.FIRST = "First ";
        this.NEW_CONNECTION_FOR = "New Connection For ";
        this.CREATED = " Created";
        this.NUMBER_OF_SQL_CONNECTIONS_FOR = "Number Of Sql Connections for: ";
        this.NUMBER_OF_SQL_CONNECTION_VECTORS = "Number Of Sql Connection Vectors: ";
        this.IS = " is ";
        this.CONNECTION_ALLREADY_CLOSED = "Connection AllReady Closed";
        this.METHOD_GET = "get()";
        this.METHOD_ADD = "add()";
    }
    function staticGet_instance() {
        if (::SqlConnectionPool.jclinitstate[0] != 3) {
            ::jclinit(::SqlConnectionPool);
            if (!("SqlConnectionPool.instance" in ::jstatic)) {
                ::jstatic["SqlConnectionPool.instance"] <- null;
                ::jstatic["SqlConnectionPool.instance"] <- ::SqlConnectionPool().jinit_SqlConnectionPool_0();
            }
        }
        return ::jstatic["SqlConnectionPool.instance"];
    }
    function staticSet_instance(value) {
        if (::SqlConnectionPool.jclinitstate[0] != 3) ::jclinit(::SqlConnectionPool);
        ::jstatic["SqlConnectionPool.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SqlConnectionPool, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SqlConnectionPool.staticGet_instance();
    }
    

    function jinit_SqlConnectionPool_0() {
        if (::SqlConnectionPool.jclinitstate[0] != 3) ::jclinit(::SqlConnectionPool);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SqlConnectionPool();
        return this;
    }
    

    function get_1(url) {
        if ((this.connectionHashMap == null)) {
            this.connectionHashMap = this.stdUtil.createHashMap_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL)) {
                this.logUtil.putF_3((this.FIRST_NEW_CONNECTION_CREATED + url), this, this.METHOD_GET);
            }
            return ::DriverManager.getConnection_1(url);
        } else {
            local connectionVector = this.connectionHashMap.get_1(url);
            if ((connectionVector == null)) {
                connectionVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1(this.FIRST);
                    stringBuffer.append_1(this.NEW_CONNECTION_FOR);
                    stringBuffer.append_1(url);
                    stringBuffer.append_1(this.CREATED);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_GET);
                }
                return ::DriverManager.getConnection_1(url);
            } else if ((connectionVector.size_0() == 0)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL)) {
                    this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.NEW_CONNECTION_FOR).append_1(url).append_1(this.CREATED), "toString_0"), this, this.METHOD_GET);
                }
                return ::DriverManager.getConnection_1(url);
            } else {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                local size = connectionVector.size_0();
                for (local i = 0; (i < size); i++) {
                    local sqlConnection = connectionVector.get_1(i);
                    if (!sqlConnection.isClosed_0()) {
                        connectionVector.remove_1(sqlConnection);
                        this.connectionHashMap.put_2(url, connectionVector);
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL)) {
                            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                            stringBuffer.append_1(this.NUMBER_OF_SQL_CONNECTIONS_FOR);
                            stringBuffer.append_1(url);
                            stringBuffer.append_1(this.IS);
                            stringBuffer.appendint_1(connectionVector.size_0());
                            this.logUtil.putF_3((this.NUMBER_OF_SQL_CONNECTION_VECTORS + ::jstr(this.connectionHashMap.size_0())), this, this.METHOD_GET);
                            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_GET);
                        }
                        return sqlConnection;
                    }
                }
            }
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.NEW_CONNECTION_FOR);
            stringBuffer.append_1(url);
            stringBuffer.append_1(this.CREATED);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_GET);
        }
        return ::DriverManager.getConnection_1(url);
    }
    

    function add_2(url, sqlConnection) {
        if (!sqlConnection.isClosed_0()) {
            local connectionVector = null;
            if ((this.connectionHashMap == null)) {
                this.connectionHashMap = this.stdUtil.createHashMap_0();
                connectionVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
                connectionVector.add_1(sqlConnection);
            } else {
                connectionVector = this.connectionHashMap.get_1(url);
                if ((connectionVector == null)) {
                    connectionVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
                }
                connectionVector.add_1(sqlConnection);
                this.connectionHashMap.put_2(url, connectionVector);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1(this.NUMBER_OF_SQL_CONNECTIONS_FOR);
                stringBuffer.append_1(url);
                stringBuffer.append_1(this.IS);
                stringBuffer.appendint_1(connectionVector.size_0());
                this.logUtil.putF_3((this.NUMBER_OF_SQL_CONNECTION_VECTORS + ::jstr(this.connectionHashMap.size_0())), this, this.METHOD_ADD);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_ADD);
            }
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL)) {
            this.logUtil.putF_3(this.CONNECTION_ALLREADY_CLOSED, this, this.METHOD_ADD);
        }
    }
}


