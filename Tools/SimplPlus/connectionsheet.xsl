<?xml version='1.0'?>

<!--
  
  XSLT Stylesheet for Crestron Connection Sheet Reports
  
  Copyright Crestron Electronics, Inc. 2001
  
  If you know the XSLT stylesheet language, you can modify this file to alter the
  form of the connection sheet outputs (we suggest you make a backup first!).
  
  For information regarding the XML source data, open an existing program in
  SIMPL Windows and create a connection sheet report. Then open the file
  
    <program name>_cnx.xml
    
  in Windows Explorer to examine its content. This is the data that the
  XSLT stylesheet operates on.
  
-->  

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
            <style type="text/css">  	
              	td, th	 {border-style:solid;
            	          border-color:black}
            </style>
            <style type="text/css">
            	table 	{width:6.5in;
            			 border-style:solid;
            			 border-color:black}
            </style>
           <style type="text/css">
           		caption {text-align:left}
           </style>  
          </head>
          
          <body bgcolor="white">
            <table border="1" cellspacing="0" cellpadding="2">
			  <tr>
			    <td width="100%" colspan="3" style="font-size:12pt">
		            <img height="50" width="265" hspace="10" src="file:///{appPath}logogr.jpg"/>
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
            <xsl:apply-templates/>
          </body>
        </html>
      </xsl:template>  
      
      <!-- create a table for every device that has one or more child device -->
      <xsl:template match="device[device]">
        <table border="1" cellspacing="0" cellpadding="2">
          <caption>
              <b>Name: </b><xsl:value-of select="name"/><br/>
              <b>Model: </b><xsl:value-of select="model"/><br/>
              <b>Location: </b>
              <xsl:for-each select="ancestor-or-self::device[position()!=last()]">
              	<xsl:value-of select="parent::device/model"/>&#160;<xsl:value-of select="address/@prefix"/>&#160;<xsl:value-of select="address"/>
              	<xsl:if test="position() != last()">/</xsl:if>
              </xsl:for-each>	
          </caption>
          <tr>
            <th width="10%">Address</th>
            <th width="15%">Model</th>
            <th width="20%">Function</th>
            <th width="20%">Equipment</th>
            <th width="35%">Notes</th>
          </tr>
          <xsl:for-each select="device">
			<tr>
			  <td><xsl:value-of select="address/@prefix"/>&#160;<xsl:value-of select="address"/></td>
			  <td>
			      <xsl:choose>
	                  <xsl:when test="name">
	                    <xsl:value-of select="name" disable-output-escaping="yes"/>
	                    <xsl:if test="name != model">
	                      &#160;(<xsl:value-of select="model"/>)
	                    </xsl:if>  
	                  </xsl:when>  
	                  <xsl:otherwise>
	                    <xsl:value-of select="model"/>&#160;
	                  </xsl:otherwise>
	              </xsl:choose>    
              </td>
              <td><xsl:value-of select="function"/>&#160;</td>
			  <td><xsl:value-of select="equipment"/>&#160;</td>
              <td><xsl:value-of disable-output-escaping="yes" select="notes"/>&#160;</td>
<!--              <td><xsl:value-of select="notes/."/>&#160;</td> -->
			</tr>            
          </xsl:for-each>
        </table>
        <br/><br/><br/>
        <xsl:apply-templates/>
      </xsl:template>

	  
<!--
	  <xsl:template match="notes">
	    <xsl:apply-templates/>
	  </xsl:template> 	
	  
      <xsl:template match="br">
        <br/>
      </xsl:template>  
-->
	  <xsl:template match="text()">
      </xsl:template>

</xsl:stylesheet>
