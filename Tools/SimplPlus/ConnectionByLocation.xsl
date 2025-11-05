<?xml version='1.0'?>

<xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
       
      <xsl:output method="html" version="4.0" encoding="utf-8"/>
      <xsl:template match="connectionSheet">
        <html>
          <head>
            <title>Connection Sheet Report</title>
            <style type="text/css">
            	body	{color:black; background-color:white}
            </style>
            <style type="text/css">
              	td, th, caption   {font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 10pt}
            </style>
            <style type="text/css">  	<!-- be careful when using styles with tables, can be unpredictable -->
              	td, th	 {border-style:solid;
            	          border-color:black}
            </style>
            <style type="text/css">		<!-- be careful when using styles with tables, can be unpredictable -->
            	table 	{width:6.5in;
            			 border-style:solid;
            			 border-color:black}
            </style>
           <style type="text/css">
           		caption {text-align:left}
           </style>  
          </head>
          
          <body bgcolor="white">

			<!-- Header table -->
            <table border="1" cellspacing="0" cellpadding="2">
			  <tr>
			    <td width="100%" colspan="3" style="font-size:12pt">
		            <img height="50" width="265" hspace="10" src="file:///{appPath}logogr.jpg"/>
		            <br/><b>Connection Sheet Report (by Location)</b>
                </td>
		      </tr>      
			  <tr>
			    <td width="60%" colspan="2"><b>Dealer: </b> <xsl:value-of select="dealer"/></td>
                <td width="40%"><b>Designer: </b><xsl:value-of select="designer"/></td>
		      </tr>      
			  <tr>
			    <td width="33%"><b>System #: </b><xsl:value-of select="jobNumber"/></td>
                <td width="33%"><b>Created: </b><xsl:value-of select="created"/></td>
                <td width="33%"><b>Modified: </b><xsl:value-of select="modified"/></td>
		      </tr>      
            </table>
            <br/><br/><br/>

			<!-- Create one table for each distinct location in the program -->
			<xsl:for-each select="//location[not(. = preceding::location)]">
	            <xsl:sort select="."/>

				<table border="1" cellspacing="0" cellpadding="2">
				  <caption>
				    <b>Location: </b>
				    <xsl:choose>
				      <xsl:when test=". = ''">(Location Not Specified)</xsl:when>
				      <xsl:otherwise>  
				        <xsl:value-of select="."/>
				      </xsl:otherwise>
				    </xsl:choose>    
				  </caption>
				  <tr>
				    <th width="25%">Name</th>
				    <th width="25%">Model</th>  
				    <th width="25%">Device Address</th>  
				    <th width="25%">Notes</th>
				  </tr>  
				  
			      <xsl:for-each select="//device[location=current()]">
			        <tr>
			          <td><xsl:value-of select="name"/>&#160;</td>
			          <td><xsl:value-of select="model"/>&#160;</td>
			          <td>
			            <xsl:for-each select="ancestor-or-self::device[position()!=last()]">
              				<xsl:value-of select="parent::device/model"/>&#160;<xsl:value-of select="address/@prefix"/>&#160;<xsl:value-of select="address"/>
              				<xsl:if test="position() != last()">/</xsl:if>
              			</xsl:for-each>&#160;
              		  </td>
			          <td><xsl:value-of select="notes" disable-output-escaping="yes"/>&#160;</td>
			        </tr>  
			      </xsl:for-each>
			    </table>
			    <br/><br/><br/>  
		    </xsl:for-each>    

          </body>
        </html>
      </xsl:template>  

</xsl:stylesheet>
