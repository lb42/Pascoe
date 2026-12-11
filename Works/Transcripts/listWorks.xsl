<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
 xmlns:xs="http://www.w3.org/2001/XMLSchema"
 xmlns:t="http://www.tei-c.org/ns/1.0"
 exclude-result-prefixes="xs "
 version="3.0">
 

 
 <xsl:template match="/">
  <listWorks >
   
   <xsl:for-each select="//t:div/t:p/t:title">
    <xsl:variable name="year" select='ancestor::t:div[1]/@n'/>
    <xsl:variable name="name" >
     <xsl:choose>
      <xsl:when test="@resp">
       <xsl:value-of select='@resp'/>
      </xsl:when>
      <xsl:otherwise>
       <xsl:value-of select="normalize-space(preceding-sibling::t:name[1])"/>
      </xsl:otherwise>
     </xsl:choose>
    </xsl:variable>
    <work year="{$year}">
     <painter><xsl:value-of select="$name"/></painter>
     <title><xsl:value-of select="replace(normalize-space(.),'[`‘’“,]','')"/></title>
     <url><xsl:value-of select="@ref"/></url>
    </work><xsl:text>
</xsl:text>
   </xsl:for-each>
 </listWorks>
 </xsl:template>
 
</xsl:stylesheet>