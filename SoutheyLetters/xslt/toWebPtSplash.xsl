<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns="http://www.w3.org/1999/xhtml"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0" exclude-result-prefixes="xs tei" version="3.0">
    
    <xsl:output method="xhtml" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/>
    <xsl:strip-space elements="*"/>
    
    <!--run this xslt on each part's southey.letterlist -->

    <xsl:variable name="docId"
        select="tei:TEI/tei:teiHeader/tei:fileDesc/tei:publicationStmt/tei:idno"/>

    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>
    
    <xsl:template match="list">
        <xsl:for-each select="item">
            <xsl:apply-templates select="document(@code)/tei:TEI"/>
        </xsl:for-each>
    </xsl:template>

    <xsl:template match="tei:TEI">
        <xsl:variable name="partFolderName">
            <xsl:value-of
                select="concat('Part_', normalize-space(substring-before(substring-after(tei:teiHeader/tei:fileDesc/tei:editionStmt/tei:edition, 'Part'), tei:teiHeader/tei:fileDesc/tei:editionStmt/tei:edition/tei:date)))"
            />
        </xsl:variable>
        <xsl:result-document href="../HTML/{$partFolderName}/index.html">
        <xsl:text disable-output-escaping="yes">&lt;!DOCTYPE html&gt;</xsl:text>
        <html xml:lang="en" lang="en" id="{$docId}"
            prefix="og: http://ogp.me/ns# dcterms: http://purl.org/dc/terms/ dc: http://purl.org/dc/elements/1.1/ cha: https://cha.artsci.tamu.edu/#ns">
            <xsl:apply-templates/>
        </html>
        </xsl:result-document>
    </xsl:template>

    <xsl:template match="tei:teiHeader">
        <xsl:variable name="ptNbr">
            <xsl:value-of
                select="normalize-space(substring-before(substring-after(tei:fileDesc/tei:editionStmt/tei:edition, 'Part'), tei:fileDesc/tei:editionStmt/tei:edition/tei:date))"
            />
        </xsl:variable>
        <xsl:variable name="metaTitle">
            <xsl:value-of
                select="concat('Southey, Collected Letters, ', tei:fileDesc/tei:titleStmt/tei:title[@type = 'main'])"
            />
        </xsl:variable>
        <xsl:variable name="itemDate">
            <xsl:value-of select="concat(ancestor-or-self::tei:TEI/tei:text/tei:body/tei:div/tei:p[1], '/', ancestor-or-self::tei:TEI/tei:text/tei:body/tei:div/tei:p[last()])"/>
        </xsl:variable>
        <head>
            <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
            <title>
                <xsl:value-of select="$metaTitle"/>
            </title>
            <meta name="viewport" content="width=device-width, initial-scale=1"/>
            <meta name="cha.corpus" content="Romantic Circles"/>
            <meta name="cha:id" content="{$docId}"/>
            <meta name="viewport" content="width=device-width, initial-scale=1"/>
            <meta name="author" content="Robert Southey"/>
            <meta name="dc.creator" content="Robert Southey"/>
            <xsl:for-each select="tei:fileDesc/tei:titleStmt/tei:editor">
                <meta name="author" content="{.}"/>
                <meta name="DC.creator" content="{.}"/>
            </xsl:for-each>
            <meta name="dc.title" content="{$metaTitle}"/>
            <meta name="dcterms.type" content="Collection"/>
            <meta name="dcterms.format" content="text/html"/>
            <meta property="og:title" content="{$metaTitle}"/>
            <meta property="og:type" content="website"/>
            <meta property="og:url"
                content="https://cha.artsci.tamu.edu/SoutheyLetters/HTML/Part_{$ptNbr}/index.html"/>
            <meta property="og:image"
                content="https://cha.artsci.tamu.edu/SoutheyLetters/images/RClogo.png"/>
            <meta property="og:description" content="Letters written by Robert Southey (1774-1843)"/>
            <meta property="og:site_name" content="The Collected Letters of Roberty Southey"/>
            <xsl:for-each select="tei:fileDesc/tei:titleStmt/tei:editor">
            <meta name="dcterms.contributor" content="{.}"/>
            </xsl:for-each>
            <meta name="dcterms.contributor">
                <xsl:attribute name="content">
                    <xsl:value-of select="tei:fileDesc/tei:titleStmt/tei:respStmt/tei:resp[. = 'TEI Encoding']/following-sibling::tei:name"/>
                </xsl:attribute>
            </meta>
            <meta name="dcterms.contributor">
                <xsl:attribute name="content">
                    <xsl:value-of select="tei:fileDesc/tei:titleStmt/tei:respStmt/tei:resp[. = 'Technical Editor']/following-sibling::tei:name"/>
                </xsl:attribute>
            </meta>
            <meta name="dcterms:date" content="{$itemDate}"/>
            <meta name="dcterms.available" content="2027-01"/>
            <!-- Change the available date for future runs:
					<xsl:attribute name="content">
					<xsl:value-of select="tei:fileDesc/tei:editionStmt/tei:edition/tei:date"/>
				</xsl:attribute>
			</meta> -->
            <meta name="dcterms.publisher" content="Romantic Circles"/>
            <meta name="dcterms.source" content="https://cha.artsci.tamu.edu/SoutheyLetters"/>
            <meta name="dcterms.identifier" content="https://cha.artsci.tamu.edu/SoutheyLetters/HTML/Part_{$ptNbr}/index.html" />
            <meta name="citation_title" content="{$metaTitle}" />
            <meta name="citation_date">
                <xsl:attribute name="content">
                    <xsl:value-of select="ancestor-or-self::tei:TEI/tei:text/tei:body/tei:div/tei:p[1]"/>
                </xsl:attribute>
            </meta>
            <meta name="citation_author" content="Southey, Robert" />
            <xsl:for-each select="tei:fileDesc/tei:titleStmt/tei:editor">
                <meta name="citation_editor">
                    <xsl:attribute name="content">
                        <xsl:value-of select="concat(substring-after(., ' '), ', ', substring-before(., ' '))"/>
                    </xsl:attribute>
                </meta>
            </xsl:for-each>
            <meta name="citation_publisher" content="Romantic Circles" />
            <meta name="Section" class="staticSearch_desc" content="Editions" data-rc-search="true" data-southey-search="false" />
            <meta name="Edition" class="staticSearch_desc" content="The Collected Letters of Robert Southey" data-rc-search="true" data-southey-search="false" />
            <meta name="Kind of Document" class="staticSearch_Desc" content="index" data-rc-search="true" data-southey-search="false" />
            <link rel="stylesheet" href="../../css/southey.css"/>
            <link rel="icon" type="image/svg" href="../../images/favicon.ico"/>
            <link rel="preconnect" href="https://fonts.googleapis.com"/>
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous"/>
            <link
                href="https://fonts.googleapis.com/css2?family=Baskervville:ital,wght@0,400..700;1,400..700&amp;family=Pinyon+Script&amp;family=Space+Mono:ital,wght@0,400;0,700;1,400;1,700&amp;display=swap"
                rel="stylesheet"/>
        </head>
    </xsl:template>

    <xsl:template match="tei:text">
        <xsl:apply-templates select="tei:body"/>
    </xsl:template>

    <xsl:template match="tei:body">
        <xsl:variable name="getPartNbr">
            <xsl:value-of select="ancestor-or-self::tei:TEI/tei:teiHeader/tei:fileDesc/tei:editionStmt/tei:edition/@n"/>
        </xsl:variable>
        <xsl:variable name="getPart">
            <xsl:value-of
                select="normalize-space(substring-before(ancestor-or-self::tei:TEI/tei:teiHeader/tei:fileDesc/tei:editionStmt/tei:edition, ancestor-or-self::tei:TEI/tei:teiHeader/tei:fileDesc/tei:editionStmt/tei:edition/tei:date))"
            />
        </xsl:variable>
        <xsl:variable name="getPtNbrName">
            <xsl:value-of select="normalize-space(substring-after($getPart, 'Part'))"/>
        </xsl:variable>
        <body>
            <nav id="top">
                <p class="navTitle"><a href="../../index.html" class="siteTitle">The Collected Letters of Robert
                        Southey</a><br />General Editors Lynda Pratt, Tim Fulford, Ian Packer</p>
                <p class="homePlink">
                    <a href="../../index.html">
                        <img src="../../images/GretaHall3.png" alt="Greta Hall home button"
                            class="homeButton"/>
                    </a>
                </p>
                <ul class="nav">
                    <li class="nav"><a href="../../index.html">Home</a></li>
                    <li class="nav"><span class="drop">Parts</span>
                        <ul class="dropdown">
                            <li>
                                <a href="../../index.html">All</a>
                            </li>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '1'">
                                    <li><span class="here">One (1791-1797)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_One/index.html">One (1791-1797)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '2'">
                                    <li><span class="here">Two (1798-1803)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Two/index.html">Two (1798-1803)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '3'">
                                    <li><span class="here">Three (1804-1809)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Three/index.html">Three (1804-1809)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '4'">
                                    <li><span class="here">Four (1810-1815)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Four/index.html">Four (1810-1815)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '5'">
                                    <li><span class="here">Five (1816-1818)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Five/index.html">Five (1816-1818)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '6'">
                                    <li><span class="here">Six (1819-1821)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Six/index.html">Six (1819-1821)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '7'">
                                    <li><span class="here">Seven (1822-1824)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Seven/index.html">Seven (1822-1824)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '8'">
                                    <li><span class="here">Eight (1825-1827)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Eight/index.html">Eight (1825-1827)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '9'">
                                    <li><span class="here">Nine (1828-1830)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Nine/index.html">Nine (1828-1830)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '10'">
                                    <li><span class="here">Ten (1831-1833)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Ten/index.html">Ten (1831-1833)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '11'">
                                    <li><span class="here">Eleven (1834-1836)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Eleven/index.html">Eleven (1834-1836)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:choose>
                                <xsl:when test="$getPartNbr = '12'">
                                    <li><span class="here">Twelve (1837-1839)</span></li>
                                </xsl:when>
                                <xsl:otherwise>
                                    <li>
                                        <a href="../Part_Twelve/index.html">Twelve (1837-1839)</a>
                                    </li>
                                </xsl:otherwise>
                            </xsl:choose>
                        </ul>
                    </li>
                    <li class="nav"><span class="drop">People</span><ul class="dropdown">
                            <li><a href="../paratext/people.html">All</a></li>
                            <li><a href="../paratext/corresp.html">Correspondents</a></li>
                            <li><a href="../paratext/mentioned.html">People mentioned</a></li>
                    </ul>
                    </li>
                    <li class="nav"><span class="drop">More Info</span><ul class="dropdown">
                            <li><a href="../paratext/about.html">About</a></li>
                            <li><a href="../paratext/places.html">Places</a></li>
                            <li><a href="../paratext/chrono.html">Chronology</a></li>
                            <li><a href="../paratext/introductions.html">Introductions</a></li>
                            <li><a href="../paratext/appendices.html">Appendices</a></li>
                            <li><a href="../paratext/networks.html">Networks</a></li>
                    </ul>
                    </li>
                    <li class="nav"><a href="../search.html">Search</a></li>
                </ul>
            </nav>
            <main>
                <div class="letList">
                    <h1>The Collected Letters of Robert Southey</h1>
                    <h2>
                        <xsl:value-of
                            select="ancestor-or-self::tei:TEI/tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title[@type = 'main']"
                        />
                    </h2>
                    <ul>
                        <li>
                            <a>
                                <xsl:attribute name="href">
                                    <xsl:value-of
                                        select="concat('southey.part', $getPtNbrName, 'Intro.html')"/>
                                </xsl:attribute>
                                <xsl:text>Introduction to </xsl:text>
                                <xsl:value-of select="$getPart"/>
                            </a>
                        </li>
                        <li>Letters dated:
                            <ul>
                                <xsl:for-each select="tei:div/tei:p">
                                    <li>
                                        <a>
                                            <xsl:attribute name="href">
                                                <xsl:value-of select="concat('#', ., 'y')"/>
                                            </xsl:attribute>
                                            <xsl:value-of select="."/>
                                        </a>
                                    </li>
                                </xsl:for-each>
                            </ul>
                        </li>
                    </ul>
                    <hr/>
                    <xsl:apply-templates select="tei:div"/>
                </div>
            </main>
        </body>
    </xsl:template>

    <xsl:template match="tei:div">
        <xsl:apply-templates/>
    </xsl:template>

    <xsl:template match="tei:head">
        <h2>
            <xsl:value-of select="."/>
        </h2>
    </xsl:template>

    <xsl:template match="tei:p">
        <h3>
            <xsl:attribute name="id" select="concat(., 'y')"/>
            <strong>
                <xsl:value-of select="."/>
            </strong>
        </h3>
    </xsl:template>

    <xsl:template match="tei:list">
        <ul class="letYrList">
            <xsl:apply-templates select="tei:item"/>
        </ul>
        <p>
            <em>
                <a href="#top">Back to top</a>
            </em>
        </p>
    </xsl:template>

    <xsl:template match="tei:item">
        <xsl:variable name="ptNBR">
            <xsl:value-of select="ancestor-or-self::tei:TEI/tei:teiHeader/tei:fileDesc/tei:editionStmt/tei:edition/@n"/>
        </xsl:variable>
        <li>
            <xsl:attribute name="id" select="concat($ptNBR, '.', @n)"/>
            <xsl:apply-templates/>
        </li>
    </xsl:template>

<xsl:template match="tei:ref">
    <a>
        <xsl:attribute name="href">
            <xsl:value-of select="@target"/>
        </xsl:attribute>
        <xsl:apply-templates/>
    </a>
    <xsl:text> </xsl:text>
</xsl:template>

</xsl:stylesheet>
