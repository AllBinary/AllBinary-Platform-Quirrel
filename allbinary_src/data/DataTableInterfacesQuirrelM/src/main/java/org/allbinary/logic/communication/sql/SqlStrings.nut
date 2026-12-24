// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql

::SqlStrings <- class(::JObject) {
    static jclassname = "SqlStrings";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";
    static jclinitstate = [0, "SqlStrings"];
    CREATE_DATABASE = null;
    DROP_TABLE = null;
    CREATE_TABLE = null;
    START = null;
    SELECT = null;
    FROM = null;
    SELECT_ALL = null;
    WHERE = null;
    AND = null;
    UPDATE = null;
    SET = null;
    SELECT_ALL_FROM = null;
    DELETE = null;
    LIKE_QUOTE = null;
    INSERT_INTO = null;
    VALUES = null;
    ORDER_BY = null;
    COUNT = null;
    ASC = null;
    DESC = null;
    PRIMARY_KEY = null;
    END = null;
    EQUAL_QUOTE = null;
    CLOSE_QUOTE = null;
    EQUAL_QUOTE_NO_SPACE = null;
    ESCAPE = null;
    DOUBLE_ESCAPE = null;
    MORE_THAN_QUOTE = null;
    LESS_THAN_QUOTE = null;
    SINGLE_QUOTE_COMMA_SEP = null;
    ID = null;
    SQL_STATEMENT_LABEL = null;
    COLUMN_VALUE = null;
    CREATE_RETURN = null;
    FIELD_VALUE = null;

    function initFields_SqlStrings() {
        this.CREATE_DATABASE = "CREATE DATABASE ";
        this.DROP_TABLE = "DROP TABLE ";
        this.CREATE_TABLE = "CREATE TABLE ";
        this.START = " (";
        this.SELECT = "SELECT ";
        this.FROM = " FROM ";
        this.SELECT_ALL = "SELECT *";
        this.WHERE = " WHERE ";
        this.AND = " AND ";
        this.UPDATE = "UPDATE ";
        this.SET = " SET ";
        this.SELECT_ALL_FROM = (this.SELECT_ALL + this.FROM);
        this.DELETE = "DELETE";
        this.LIKE_QUOTE = " LIKE \"";
        this.INSERT_INTO = "INSERT INTO ";
        this.VALUES = " VALUES ('";
        this.ORDER_BY = "ORDER BY";
        this.COUNT = "COUNT(";
        this.ASC = "ASC";
        this.DESC = "DESC";
        this.PRIMARY_KEY = "PRIMARY KEY(";
        this.END = ") )";
        this.EQUAL_QUOTE = " = \"";
        this.CLOSE_QUOTE = ::CommonSeps.getInstance_0().QUOTE;
        this.EQUAL_QUOTE_NO_SPACE = "=\"";
        this.ESCAPE = "\\";
        this.DOUBLE_ESCAPE = "\\\\";
        this.MORE_THAN_QUOTE = " > \"";
        this.LESS_THAN_QUOTE = " < \"";
        this.SINGLE_QUOTE_COMMA_SEP = "','";
        this.ID = "ID";
        this.SQL_STATEMENT_LABEL = "SQL Statement: ";
        this.COLUMN_VALUE = "\nColumn Value: ";
        this.CREATE_RETURN = " Created Successfully";
        this.FIELD_VALUE = "\nField Value: ";
    }

    function jinit_SqlStrings_0() {
        if (::SqlStrings.jclinitstate[0] != 3) ::jclinit(::SqlStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SqlStrings();
        return this;
    }
    function staticGet_instance() {
        if (::SqlStrings.jclinitstate[0] != 3) {
            ::jclinit(::SqlStrings);
            if (!("SqlStrings.instance" in ::jstatic)) {
                ::jstatic["SqlStrings.instance"] <- null;
                ::jstatic["SqlStrings.instance"] <- ::SqlStrings().jinit_SqlStrings_0();
            }
        }
        return ::jstatic["SqlStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::SqlStrings.jclinitstate[0] != 3) ::jclinit(::SqlStrings);
        ::jstatic["SqlStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SqlStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SqlStrings.staticGet_instance();
    }
}


