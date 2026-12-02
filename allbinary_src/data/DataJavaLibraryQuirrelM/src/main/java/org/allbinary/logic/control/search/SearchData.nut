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
// package org.allbinary.logic.control.search

::SearchData <- class(::JObject) {
    static jclassname = "SearchData";
    static jpackage = "org.allbinary.logic.control.search";
    static jinterfaces = " ";

    function initFields_SearchData() {
    }
    function staticGet_TOTAL_NUMBER_PAGES() {
        if (!("SearchData.TOTAL_NUMBER_PAGES" in ::jstatic)) {
            ::jstatic["SearchData.TOTAL_NUMBER_PAGES"] <- null;
            ::jstatic["SearchData.TOTAL_NUMBER_PAGES"] <- "SEARCHDATA_TOTALNUMBEROFPAGES";
        }
        return ::jstatic["SearchData.TOTAL_NUMBER_PAGES"];
    }
    function staticSet_TOTAL_NUMBER_PAGES(value) {
        ::jstatic["SearchData.TOTAL_NUMBER_PAGES"] <- value;
        return value;
    };
    function staticGet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE() {
        if (!("SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE" in ::jstatic)) {
            ::jstatic["SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE"] <- null;
            ::jstatic["SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE"] <- "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE";
        }
        return ::jstatic["SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE"];
    }
    function staticSet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(value) {
        ::jstatic["SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE"] <- value;
        return value;
    };
    function staticGet_TOTAL_NUMBER_ITEMS() {
        if (!("SearchData.TOTAL_NUMBER_ITEMS" in ::jstatic)) {
            ::jstatic["SearchData.TOTAL_NUMBER_ITEMS"] <- null;
            ::jstatic["SearchData.TOTAL_NUMBER_ITEMS"] <- "SEARCHDATA_TOTALNUMBEROFITEMS";
        }
        return ::jstatic["SearchData.TOTAL_NUMBER_ITEMS"];
    }
    function staticSet_TOTAL_NUMBER_ITEMS(value) {
        ::jstatic["SearchData.TOTAL_NUMBER_ITEMS"] <- value;
        return value;
    };
    function staticGet_DEFAULT_PAGE_LENGTH() {
        if (!("SearchData.DEFAULT_PAGE_LENGTH" in ::jstatic)) {
            ::jstatic["SearchData.DEFAULT_PAGE_LENGTH"] <- 0;
            ::jstatic["SearchData.DEFAULT_PAGE_LENGTH"] <- 10;
        }
        return ::jstatic["SearchData.DEFAULT_PAGE_LENGTH"];
    }
    function staticSet_DEFAULT_PAGE_LENGTH(value) {
        ::jstatic["SearchData.DEFAULT_PAGE_LENGTH"] <- value;
        return value;
    };
    function staticGet_GENERATESTATICPAGES() {
        if (!("SearchData.GENERATESTATICPAGES" in ::jstatic)) {
            ::jstatic["SearchData.GENERATESTATICPAGES"] <- null;
            ::jstatic["SearchData.GENERATESTATICPAGES"] <- "Generate Static Pages";
        }
        return ::jstatic["SearchData.GENERATESTATICPAGES"];
    }
    function staticSet_GENERATESTATICPAGES(value) {
        ::jstatic["SearchData.GENERATESTATICPAGES"] <- value;
        return value;
    };
    function staticGet_SEARCHBYSUMMARY() {
        if (!("SearchData.SEARCHBYSUMMARY" in ::jstatic)) {
            ::jstatic["SearchData.SEARCHBYSUMMARY"] <- null;
            ::jstatic["SearchData.SEARCHBYSUMMARY"] <- "Search By Summary";
        }
        return ::jstatic["SearchData.SEARCHBYSUMMARY"];
    }
    function staticSet_SEARCHBYSUMMARY(value) {
        ::jstatic["SearchData.SEARCHBYSUMMARY"] <- value;
        return value;
    };
    function staticGet_SEARCHBYDESCRIPTION() {
        if (!("SearchData.SEARCHBYDESCRIPTION" in ::jstatic)) {
            ::jstatic["SearchData.SEARCHBYDESCRIPTION"] <- null;
            ::jstatic["SearchData.SEARCHBYDESCRIPTION"] <- "Search By Description";
        }
        return ::jstatic["SearchData.SEARCHBYDESCRIPTION"];
    }
    function staticSet_SEARCHBYDESCRIPTION(value) {
        ::jstatic["SearchData.SEARCHBYDESCRIPTION"] <- value;
        return value;
    };
    function staticGet_SEARCHBYCATEGORY() {
        if (!("SearchData.SEARCHBYCATEGORY" in ::jstatic)) {
            ::jstatic["SearchData.SEARCHBYCATEGORY"] <- null;
            ::jstatic["SearchData.SEARCHBYCATEGORY"] <- "Search By Category";
        }
        return ::jstatic["SearchData.SEARCHBYCATEGORY"];
    }
    function staticSet_SEARCHBYCATEGORY(value) {
        ::jstatic["SearchData.SEARCHBYCATEGORY"] <- value;
        return value;
    };
    function staticGet_SEARCHCATEGORIES() {
        if (!("SearchData.SEARCHCATEGORIES" in ::jstatic)) {
            ::jstatic["SearchData.SEARCHCATEGORIES"] <- null;
            ::jstatic["SearchData.SEARCHCATEGORIES"] <- "Search Categories";
        }
        return ::jstatic["SearchData.SEARCHCATEGORIES"];
    }
    function staticSet_SEARCHCATEGORIES(value) {
        ::jstatic["SearchData.SEARCHCATEGORIES"] <- value;
        return value;
    };
    function staticGet_FILENAME() {
        if (!("SearchData.FILENAME" in ::jstatic)) {
            ::jstatic["SearchData.FILENAME"] <- null;
            ::jstatic["SearchData.FILENAME"] <- "SEARCHDATA_BASEFILENAME";
        }
        return ::jstatic["SearchData.FILENAME"];
    }
    function staticSet_FILENAME(value) {
        ::jstatic["SearchData.FILENAME"] <- value;
        return value;
    };
    function staticGet_COLUMNNAME() {
        if (!("SearchData.COLUMNNAME" in ::jstatic)) {
            ::jstatic["SearchData.COLUMNNAME"] <- null;
            ::jstatic["SearchData.COLUMNNAME"] <- "COLUMN_NAME";
        }
        return ::jstatic["SearchData.COLUMNNAME"];
    }
    function staticSet_COLUMNNAME(value) {
        ::jstatic["SearchData.COLUMNNAME"] <- value;
        return value;
    };
    function staticGet_COLUMNVALUE() {
        if (!("SearchData.COLUMNVALUE" in ::jstatic)) {
            ::jstatic["SearchData.COLUMNVALUE"] <- null;
            ::jstatic["SearchData.COLUMNVALUE"] <- "COLUMN_VALUE";
        }
        return ::jstatic["SearchData.COLUMNVALUE"];
    }
    function staticSet_COLUMNVALUE(value) {
        ::jstatic["SearchData.COLUMNVALUE"] <- value;
        return value;
    };
    function staticGet_PARAMS() {
        if (!("SearchData.PARAMS" in ::jstatic)) {
            ::jstatic["SearchData.PARAMS"] <- null;
            ::jstatic["SearchData.PARAMS"] <- "SEARCHDATA_PARAMS";
        }
        return ::jstatic["SearchData.PARAMS"];
    }
    function staticSet_PARAMS(value) {
        ::jstatic["SearchData.PARAMS"] <- value;
        return value;
    };
    function staticGet_LENGTH() {
        if (!("SearchData.LENGTH" in ::jstatic)) {
            ::jstatic["SearchData.LENGTH"] <- null;
            ::jstatic["SearchData.LENGTH"] <- "SEARCHDATA_LENGTH";
        }
        return ::jstatic["SearchData.LENGTH"];
    }
    function staticSet_LENGTH(value) {
        ::jstatic["SearchData.LENGTH"] <- value;
        return value;
    };
    function staticGet_ORDER() {
        if (!("SearchData.ORDER" in ::jstatic)) {
            ::jstatic["SearchData.ORDER"] <- null;
            ::jstatic["SearchData.ORDER"] <- "SEARCHDATA_ORDER";
        }
        return ::jstatic["SearchData.ORDER"];
    }
    function staticSet_ORDER(value) {
        ::jstatic["SearchData.ORDER"] <- value;
        return value;
    };
    function staticGet_PAGE() {
        if (!("SearchData.PAGE" in ::jstatic)) {
            ::jstatic["SearchData.PAGE"] <- null;
            ::jstatic["SearchData.PAGE"] <- "SEARCHDATA_PAGE";
        }
        return ::jstatic["SearchData.PAGE"];
    }
    function staticSet_PAGE(value) {
        ::jstatic["SearchData.PAGE"] <- value;
        return value;
    };
    function staticGet_FIELDS() {
        if (!("SearchData.FIELDS" in ::jstatic)) {
            ::jstatic["SearchData.FIELDS"] <- null;
            ::jstatic["SearchData.FIELDS"] <- "SEARCHDATA_FIELDS";
        }
        return ::jstatic["SearchData.FIELDS"];
    }
    function staticSet_FIELDS(value) {
        ::jstatic["SearchData.FIELDS"] <- value;
        return value;
    };
    function staticGet_FIELD() {
        if (!("SearchData.FIELD" in ::jstatic)) {
            ::jstatic["SearchData.FIELD"] <- null;
            ::jstatic["SearchData.FIELD"] <- "SEARCHDATA_FIELD";
        }
        return ::jstatic["SearchData.FIELD"];
    }
    function staticSet_FIELD(value) {
        ::jstatic["SearchData.FIELD"] <- value;
        return value;
    };
    function staticGet_SORTBY() {
        if (!("SearchData.SORTBY" in ::jstatic)) {
            ::jstatic["SearchData.SORTBY"] <- null;
            ::jstatic["SearchData.SORTBY"] <- "SEARCHDATA_SORTBY";
        }
        return ::jstatic["SearchData.SORTBY"];
    }
    function staticSet_SORTBY(value) {
        ::jstatic["SearchData.SORTBY"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("SearchData.TYPE" in ::jstatic)) {
            ::jstatic["SearchData.TYPE"] <- null;
            ::jstatic["SearchData.TYPE"] <- "SEARCHDATA_TYPE";
        }
        return ::jstatic["SearchData.TYPE"];
    }
    function staticSet_TYPE(value) {
        ::jstatic["SearchData.TYPE"] <- value;
        return value;
    };
    function staticGet_PAGE_INFO() {
        if (!("SearchData.PAGE_INFO" in ::jstatic)) {
            ::jstatic["SearchData.PAGE_INFO"] <- null;
            ::jstatic["SearchData.PAGE_INFO"] <- "pageInfo";
        }
        return ::jstatic["SearchData.PAGE_INFO"];
    }
    function staticSet_PAGE_INFO(value) {
        ::jstatic["SearchData.PAGE_INFO"] <- value;
        return value;
    };
    function staticGet_SEARCH() {
        if (!("SearchData.SEARCH" in ::jstatic)) {
            ::jstatic["SearchData.SEARCH"] <- null;
            ::jstatic["SearchData.SEARCH"] <- "search";
        }
        return ::jstatic["SearchData.SEARCH"];
    }
    function staticSet_SEARCH(value) {
        ::jstatic["SearchData.SEARCH"] <- value;
        return value;
    };
    function staticGet_MAKEPUBLIC() {
        if (!("SearchData.MAKEPUBLIC" in ::jstatic)) {
            ::jstatic["SearchData.MAKEPUBLIC"] <- null;
            ::jstatic["SearchData.MAKEPUBLIC"] <- "Make Public";
        }
        return ::jstatic["SearchData.MAKEPUBLIC"];
    }
    function staticSet_MAKEPUBLIC(value) {
        ::jstatic["SearchData.MAKEPUBLIC"] <- value;
        return value;
    };
    

    function jinit_SearchData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SearchData();
        return this;
    }
}


