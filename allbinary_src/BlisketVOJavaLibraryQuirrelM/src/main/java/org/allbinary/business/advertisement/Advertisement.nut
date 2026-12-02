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
// package org.allbinary.business.advertisement

::Advertisement <- class(::JObject) {
    static jclassname = "Advertisement";
    static jpackage = "org.allbinary.business.advertisement";
    static jinterfaces = " AdvertisementInterface ";
    artist = null;
    artistLink = null;
    title = null;
    dateAdded = null;
    directory = null;
    framedLink = null;
    rank = 0;
    listPrice = null;
    ourPrice = null;
    image = null;
    product = null;
    thumbnail = null;
    displayInBrowserContraintsInterface = null;

    function initFields_Advertisement() {
        this.artist = null;
        this.artistLink = null;
        this.title = null;
        this.dateAdded = null;
        this.directory = null;
        this.framedLink = null;
        this.rank = 0;
        this.listPrice = null;
        this.ourPrice = null;
        this.image = null;
        this.product = null;
        this.thumbnail = null;
        ;
    }
    

    function jinit_Advertisement_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Advertisement();
        this.displayInBrowserContraintsInterface = null;
        return this;
    }
    

    function getArtist_0() {
        return this.artist;
    }
    

    function setArtist_1(artist) {
        this.artist = artist;
    }
    

    function getArtistLink_0() {
        return this.artistLink;
    }
    

    function setArtistLink_1(artistLink) {
        this.artistLink = artistLink;
    }
    

    function getTitle_0() {
        return this.title;
    }
    

    function setTitle_1(title) {
        this.title = title;
    }
    

    function getDateAdded_0() {
        return this.dateAdded;
    }
    

    function setDateAdded_1(dateAdded) {
        this.dateAdded = dateAdded;
    }
    

    function getDirectory_0() {
        return this.directory;
    }
    

    function setDirectory_1(directory) {
        this.directory = directory;
    }
    

    function getFramedLink_0() {
        return this.framedLink;
    }
    

    function setFramedLink_1(framedLink) {
        this.framedLink = framedLink;
    }
    

    function getListPrice_0() {
        return this.listPrice;
    }
    

    function setListPrice_1(listPrice) {
        this.listPrice = listPrice;
    }
    

    function getOurPrice_0() {
        return this.ourPrice;
    }
    

    function setOurPrice_1(ourPrice) {
        this.ourPrice = ourPrice;
    }
    

    function getRank_0() {
        return this.rank;
    }
    

    function setRank_1(rank) {
        this.rank = rank;
    }
    

    function getImage_0() {
        return this.image;
    }
    

    function setImage_1(image) {
        this.image = image;
    }
    

    function getProduct_0() {
        return this.product;
    }
    

    function setProduct_1(product) {
        this.product = product;
    }
    

    function getThumbnail_0() {
        return this.thumbnail;
    }
    

    function setThumbnail_1(thumbnail) {
        this.thumbnail = thumbnail;
    }
    

    function getDisplayInBrowserContraintsInterface_0() {
        return this.displayInBrowserContraintsInterface;
    }
}


