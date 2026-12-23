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
// package org.allbinary.logic.string.tokens

::UniqueTokens <- class(::JObject) {
    static jclassname = "UniqueTokens";
    static jpackage = "org.allbinary.logic.string.tokens";
    static jinterfaces = " ";
    specialCharacters = null;

    function initFields_UniqueTokens() {
        this.specialCharacters = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_UniqueTokens_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UniqueTokens();
        this.specialCharacters.add_1("!");
        this.specialCharacters.add_1("@");
        this.specialCharacters.add_1(::CommonPhoneStrings.getInstance_0().POUND);
        this.specialCharacters.add_1("$");
        this.specialCharacters.add_1("%");
        this.specialCharacters.add_1("^");
        this.specialCharacters.add_1(::CommonSeps.getInstance_0().AMPERSAND);
        this.specialCharacters.add_1(::CommonPhoneStrings.getInstance_0().STAR);
        this.specialCharacters.add_1("(");
        this.specialCharacters.add_1(")");
        this.specialCharacters.add_1("-");
        this.specialCharacters.add_1("_");
        this.specialCharacters.add_1("+");
        this.specialCharacters.add_1("=");
        this.specialCharacters.add_1("\\");
        this.specialCharacters.add_1("|");
        this.specialCharacters.add_1(::AbPathData.getInstance_0().EXTENSION_SEP);
        this.specialCharacters.add_1(",");
        this.specialCharacters.add_1("<");
        this.specialCharacters.add_1(">");
        this.specialCharacters.add_1("?");
        this.specialCharacters.add_1("/");
        this.specialCharacters.add_1("~");
        this.specialCharacters.add_1("`");
        return this;
    }
    

    function getWhithoutDashesAndSkipNumberOnlyTokens_1(stringVector) {
        try {
            local hashSet = ::HashSet().jinit_HashSet_0();
            local index = 0;
            local commonSeps = ::CommonSeps.getInstance_0();
            while ((index < stringVector.size_0())) {
                local keywords = stringVector.get_1(index);
                local tokenizer = ::Tokenizer().jinit_Tokenizer_1(commonSeps.COMMA);
                local keywordVector = tokenizer.getTokensFromString_2(keywords, ::BasicArrayListD().jinit_BasicArrayListD_0());
                for (local forIndex = 0; (forIndex < keywordVector.size_0()); forIndex++) {
                    local cleanString = keywordVector.get_1(forIndex);
                    cleanString = ::jcall(cleanString, "trim_0");
                    if ((::jcall(cleanString, "indexOf_1", '-') != ::jint(-1))) {
                        cleanString = ::Replace().jinit_Replace_2("-", commonSeps.SPACE).all_1(cleanString);
                    }
                    hashSet.add_1(cleanString);
                    if ((::jcall(cleanString, "indexOf_1", ' ') != ::jint(-1))) {
                        local spaceTokenizer = ::Tokenizer().jinit_Tokenizer_1(commonSeps.SPACE);
                        local subKeywordVector = spaceTokenizer.getTokensFromString_2(cleanString, ::BasicArrayListD().jinit_BasicArrayListD_0());
                        for (local spaceIndex = 0; (spaceIndex < subKeywordVector.size_0()); spaceIndex++) {
                            local subCleanString = subKeywordVector.get_1(spaceIndex);
                            if ((!this.isSpecialCharacter_1(subCleanString) && !this.numberOnly_1(subCleanString))) {
                                hashSet.add_1(subCleanString);
                            }
                        }
                    }
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            return hashSet;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function numberOnly_1(subCleaningString) {
        try {
            ::Integer.parseInt_1(subCleaningString);
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "NumberFormatException")) {
                local e = jcaught1;
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function isSpecialCharacter_1(subCleaningString) {
        for (local index = 0; (index < this.specialCharacters.size_0()); index++) {
            if ((::jcall(subCleaningString, "compareTo_1", this.specialCharacters.get_1(index)) == 0)) {
                return true;
            }
        }
        return false;
    }
}


