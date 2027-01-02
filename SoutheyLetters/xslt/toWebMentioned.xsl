<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns="http://www.w3.org/1999/xhtml"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs" version="3.0">

    <!-- create this html page by running this xslt on INall.xml -->

    <!--  =======================================================
		revision history
	00-began with fork from /xslt/masters/HTMLtransform.xsl
	01-filled master with needed code
	02-revised plays, simplified by eliminating TOC
	03-created for CritArchive 
	04-changes 09/20/2021
	05-new, combining LL, LM, and SN, as of 8/24/22
	06-revised for P4H Fall 2022, as of 11/18/22
	07-revised for Southey 07/2026
	-->

    <!-- =======================================================
		running documents -->

    <xsl:output method="xhtml" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/>
    <xsl:strip-space elements="*"/>

    <xsl:key name="toLookup" match="name" use="@id"/>

    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>

    <xsl:template match="mentions">
        <html xml:lang="en" lang="en" id="idno"
            prefix="og: http://ogp.me/ns# dcterms: http://purl.org/dc/terms/ dc: http://purl.org/dc/elements/1.1/ cha: https://cha.artsci.tamu.edu/#ns">
            <xsl:comment>This HTML 5 page is generated from a TEI Master; do not edit.</xsl:comment>
            <head>
                <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
                <title>People Mentioned in The Collected Letters of Robert Southey</title>
                <meta name="viewport" content="width=device-width, initial-scale=1"/>
                <meta name="cha.corpus" content="Romantic Circles" />
                <meta name="author" content="Laura Mandell" />
                <meta name="dc.creator" content="Laura Mandell" />
                <meta name="dc.title"
                    content="People Mentioned in The Collected Letters of Robert Southey" />
                <meta name="dcterms.type" content="Text" />
                <meta name="dcterms.format" content="text/html" />
                <meta property="og:title"
                    content="People Mentioned in The Collected Letters of Robert Southey" />
                <meta property="og:type" content="website" />
                <meta property="og:url"
                    content="https://cha.artsci.tamu.edu/SoutheyLetters/HTML/paratext/mentioned.html" />
                <meta property="og:image"
                    content="https://cha.artsci.tamu.edu/SoutheyLetters/images/RClogo.png" />
                <meta property="og:description"
                    content="List of Letters written by Robert Southey (1774-1843)" />
                <meta name="og:site_name" content="The Collected Letters of Roberty Southey" />
                <meta name="dcterms.contributor" content="Lynda Pratt" />
                <meta name="dcterms.contributor" content="Laura Mandell" />
                <meta name="dcterms.contributor" content="Averill Buchanan" />
                <meta name="dcterms.date" content="2009/open" />
                <!-- change available with future runs -->
                <meta name="dcterms.available" content="2027-01" />
                <meta name="dcterms.publisher" content="Romantic Circles"/>
                <meta name="dcterms.source" content="https://cha.artsci.tamu.edu/SoutheyLetters" />
                <meta name="dcterms.identifier"
                    content="https://cha.artsci.tamu.edu/SoutheyLetters/HMTL/paratext/mentioned.html" />
                <meta name="citation_title" content="People Mentioned, Southey Letters" />
                <meta name="citation_date" content="2009" />
                <meta name="citation_author" content="Mandell, Laura" />
                <meta name="citation_publisher" content="Romantic Circles" />
                <meta name="Section" class="staticSearch_desc" content="Editions" data-rc-search="true" data-southey-search="false" />
                <meta name="Edition" class="staticSearch_desc" content="The Collected Letters of Robert Southey" data-rc-search="true" data-southey-search="false" />
                <meta name="Kind of Document" class="staticSearch_Desc" content="list" data-rc-search="true" data-southey-search="false" />
                <meta name="docTitle" class="staticSearch_docTitle" content="Places" data-rc-search="true" />
                <meta name="docAuthor" class="staticSearch_docAuthor" content="Laura Mandell" data-rc-search="true" />
                <meta name="Date Created" class="staticSearch_date" content="2027-01" data-rc-search="true" />
                <meta name="docSortKey" class="staticSearch_docSortKey" content="lists" data-rc-search="false" />
                <meta name="viaf" content="http://viaf.org/viaf/61576896" />
                <meta name="viaf" content="http://viaf.org/viaf/118520952" />
                <meta name="viaf" content="http://viaf.org/viaf/250654121" />
                <meta name="viaf" content="http://viaf.org/viaf/41749340" />
                <meta name="Wikidata" content="https://www.wikidata.org/entity/Q36279" />
                <meta name="Wikidata" content="https://www.wikidata.org/entity/Q216838" />
                <meta name="Wikidata" content="https://www.wikidata.org/entity/Q5977111" />
                <meta name="Wikidata" content="https://www.wikidata.org/entity/Q1277575" />
                <link rel="stylesheet" href="../../css/southey.css" />
                <link rel="icon" type="image/svg" href="../../images/favicon.ico" />
                <link rel="preconnect" href="https://fonts.googleapis.com" />
                <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
                <link
                    href="https://fonts.googleapis.com/css2?family=Baskervville:ital,wght@0,400..700;1,400..700&amp;family=Pinyon+Script&amp;family=Space+Mono:ital,wght@0,400;0,700;1,400;1,700&amp;display=swap"
                    rel="stylesheet" />
                <script src="../../js/alphaAndToggle.js" defer="defer"></script>
            </head>
            <body>
                <nav id="top">
                    <p class="navTitle"><a href="../../index.html" class="siteTitle">The Collected Letters of Robert
                            Southey</a><br />General Editors Lynda Pratt, Tim Fulford, Ian Packer</p>
                    <p class="homePlink"><a href="../../index.html"><img src="../../images/GretaHall3.png" alt="Greta Hall home button" class="homeButton" /></a></p>
                    <ul class="nav">
                        <li class="nav"><a href="../../index.html">Home</a></li>
                        <li class="nav"><span class="drop">Parts</span><ul class="dropdown">
                                <li><a href="../../index.html">All</a></li>
                                <li><a href="../Part_One/index.html">One (1791-1797)</a></li>
                                <li><a href="../Part_Two/index.html">Two (1798-1803)</a></li>
                                <li><a href="../Part_Three/index.html">Three (1804-1809)</a></li>
                                <li><a href="../Part_Four/index.html">Four (1810-1815)</a></li>
                                <li><a href="../Part_Five/index.html">Five (1816-1818)</a></li>
                                <li><a href="../Part_Six/index.html">Six (1819-1821)</a></li>
                                <li><a href="../Part_Seven/index.html">Seven (1822-1824)</a></li>
                                <li><a href="../Part_Eight/index.html">Eight (1825-1827)</a></li>
                                <li><a href="../Part_Nine/index.html">Nine (1828-1830)</a></li>
                                <li><a href="../Part_Ten/index.html">Ten (1831-1833)</a></li>
                                <li><a href="../Part_Eleven/index.html">Eleven (1834-1836)</a></li>
                                <li><a href="../Part_Twelve/index.html">Twelve (1837-1839)</a></li>
                        </ul>
                        </li>
                        <li class="nav"><span class="drop">People</span><ul class="dropdown">
                                <li><a href="../paratext/people.html">All</a></li>
                                <li><a href="../paratext/corresp.html">Correspondents</a></li>
                                <li><span class="here">People mentioned</span></li>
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
                    <div class="paratext">
                        <div class="listTitle">
                            <figure class="downloadCSV">
                                <a href="../personsCSV/allMen.csv">
                                    <img src="../../images/CSVIconBlack.png"
                                        alt="icon for CSV download" class="csvIconB"/>
                                </a>
                                <figcaption>
                                    <em>Click the icon above to</em>
                                    <br/>
                                    <em>download a list of names;</em>
                                    <br/>
                                    <em>Click the blue icons below</em>
                                    <br/>
                                    <em>for the person's letters.</em>
                                </figcaption>
                            </figure>
                            <h1>People Mentioned in</h1>
                            <h2>The Collected Letters of Robert Southey</h2>
                            <h3>(with letters addressed to them; see also the list of <a
                                    href="corresp.html">Correspondents</a>)</h3>
                        </div>
                        <div class="alphabet-container">
                            <a href="#a" class="alpha-btn">A</a>
                            <a href="#b" class="alpha-btn">B</a>
                            <a href="#c" class="alpha-btn">C</a>
                            <a href="#d" class="alpha-btn">D</a>
                            <a href="#e" class="alpha-btn">E</a>
                            <a href="#f" class="alpha-btn">F</a>
                            <a href="#g" class="alpha-btn">G</a>
                            <a href="#h" class="alpha-btn">H</a>
                            <a href="#i" class="alpha-btn">I</a>
                            <a href="#j" class="alpha-btn">J</a>
                            <a href="#k" class="alpha-btn">K</a>
                            <a href="#l" class="alpha-btn">L</a>
                            <a href="#m" class="alpha-btn">M</a>
                            <a href="#n" class="alpha-btn">N</a>
                            <a href="#o" class="alpha-btn">O</a>
                            <a href="#p" class="alpha-btn">P</a>
                            <a href="#q" class="alpha-btn">Q</a>
                            <a href="#r" class="alpha-btn">R</a>
                            <a href="#s" class="alpha-btn">S</a>
                            <a href="#t" class="alpha-btn">T</a>
                            <a href="#u" class="alpha-btn">U</a>
                            <a href="#v" class="alpha-btn">V</a>
                            <a href="#w" class="alpha-btn">W</a>
                            <a href="#x" class="alpha-btn">X</a>
                            <a href="#y" class="alpha-btn">Y</a>
                            <a href="#z" class="alpha-btn">Z</a>
                            <button class="alpha-btn clear-btn" onclick="clearAlphabetFilter()"
                                >Clear</button>
                        </div>
                        <xsl:for-each-group select="person"
                            group-by="lower-case(substring(name, 1, 1))">
                            <!-- Sort groups alphabetically -->
                            <xsl:sort select="current-grouping-key()" data-type="text"/>

                            <!-- Dynamic section heading for each letter -->
                            <h2 id="{current-grouping-key()}">
                                <xsl:value-of select="upper-case(current-grouping-key())"/>
                            </h2>

                            <dl>
                                <xsl:for-each select="current-group()">
                                    <dt>
                                        <a href="people.html#{name/@id}">
                                            <xsl:apply-templates select="name"/>
                                        </a>
                                        <a href="../personsCSV/{name/@id}.csv">
                                            <img src="../../images/CSVIcon.png"
                                                alt="icon for CSV download" class="csvIcon"/>
                                        </a>
                                    </dt>
                                    <dd>
                                        <div class="lists">
                                            <div class="menList">
                                                <h5 class="menHdr">Mentioned In:</h5>
                                                <ul class="letList">
                                                  <xsl:apply-templates select="letter"/>
                                                </ul>
                                            </div>
                                            <div class="toList">
                                                <h5 class="toHdr">Letters To:</h5>
                                                <ul class="letList">
                                                  <xsl:call-template name="getTo">
                                                  <xsl:with-param name="idNbr" select="name/@id"/>
                                                  </xsl:call-template>
                                                </ul>
                                            </div>
                                        </div>
                                    </dd>
                                </xsl:for-each>
                            </dl>
                            <p>
                                <em>
                                    <a href="#top">Back to top</a>
                                </em>
                            </p>
                        </xsl:for-each-group>
                    </div>
                </main>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="letter">
        <xsl:variable name="getPath">
            <xsl:value-of select="substring-before(substring-after(@id, 'southey.'), '.')"/>
        </xsl:variable>
        <xsl:variable name="ptPath">
            <xsl:choose>
                <xsl:when test="$getPath = '1'">Part_One</xsl:when>
                <xsl:when test="$getPath = '2'">Part_Two</xsl:when>
                <xsl:when test="$getPath = '3'">Part_Three</xsl:when>
                <xsl:when test="$getPath = '4'">Part_Four</xsl:when>
                <xsl:when test="$getPath = '5'">Part_Five</xsl:when>
                <xsl:when test="$getPath = '6'">Part_Six</xsl:when>
                <xsl:when test="$getPath = '7'">Part_Seven</xsl:when>
            </xsl:choose>
        </xsl:variable>
        <li>
            <a href="../{$ptPath}/{@id}.html">
                <xsl:value-of select="substring-before(., ',')"/>
            </a>
            <xsl:text>, </xsl:text>
            <xsl:value-of select="substring-after(., ', ')"/>
        </li>
    </xsl:template>

    <xsl:template name="getTo">
        <xsl:param name="idNbr"/>
        <xsl:for-each select="key('toLookup', $idNbr, doc(resolve-uri('TOall.xml', base-uri(/))))">
            <xsl:for-each select="following-sibling::letter">
                <xsl:variable name="getPath">
                    <xsl:value-of select="substring-before(substring-after(@id, 'southey.'), '.')"/>
                </xsl:variable>
                <xsl:variable name="ptPath">
                    <xsl:choose>
                        <xsl:when test="$getPath = '1'">Part_One</xsl:when>
                        <xsl:when test="$getPath = '2'">Part_Two</xsl:when>
                        <xsl:when test="$getPath = '3'">Part_Three</xsl:when>
                        <xsl:when test="$getPath = '4'">Part_Four</xsl:when>
                        <xsl:when test="$getPath = '5'">Part_Five</xsl:when>
                        <xsl:when test="$getPath = '6'">Part_Six</xsl:when>
                        <xsl:when test="$getPath = '7'">Part_Seven</xsl:when>
                    </xsl:choose>
                </xsl:variable>
                <li>
                    <a href="../{$ptPath}/{@id}.html">
                        <xsl:value-of select="substring-before(., ',')"/>
                    </a>
                    <xsl:text>, </xsl:text>
                    <xsl:value-of select="substring-after(., ', ')"/>
                </li>
            </xsl:for-each>
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>
