<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns="http://www.w3.org/TR/REC-html40" xmlns:saxon="http://icl.com/saxon" xmlns:xalan="http://xml.apache.org/xalan" exclude-result-prefixes="xalan">

<xsl:template name="IMC_Custom">
	<xsl:choose>
		<xsl:when test="../DataTypeName = 'Widget'">
			<xsl:call-template name="Widget"/>
		</xsl:when>		
	</xsl:choose>	
</xsl:template>

<xsl:template name="Widget">
<div id="{local-name(..)}">	
<ul id="sortable">
   <xsl:for-each select="../Data/List">
	<li class="ui-state-default">
		<div class="widget widgetStyle" onclick="{./OnClick}">
			<div id="column1Div" class="column1Div_class_Head" >
				<xsl:value-of select="./Header"/>
			</div>	
			<div id="column1Div_Content" class="column1Div_class_Content">
				<xsl:copy-of select="./Content"/>
			</div>
		</div>
	</li>
   </xsl:for-each>
</ul>
</div>
</xsl:template>

</xsl:stylesheet>