<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns="http://www.w3.org/2000/svg">

  <!-- un template connu comme une fonction ou l'on vérifie à chaque fois le bon nombre attendu-->
  <xsl:template name="verifier-regles">
    <text x="20" y="620" fill="red" font-size="14">
      <xsl:call-template name="verifier-type">
        <xsl:with-param name="type" select="'dinosaure'"/> <!-- "'dinosaure'" = "dinosaure" sous forme de texte -->
        <xsl:with-param name="attendu" select="1"/>
      </xsl:call-template>
      <xsl:call-template name="verifier-type">
        <xsl:with-param name="type" select="'sarcophage'"/>
        <xsl:with-param name="attendu" select="2"/>
      </xsl:call-template>
      <xsl:call-template name="verifier-type">
        <xsl:with-param name="type" select="'statue'"/>
        <xsl:with-param name="attendu" select="3"/>
      </xsl:call-template>
      <xsl:call-template name="verifier-type">
        <xsl:with-param name="type" select="'poignard'"/>
        <xsl:with-param name="attendu" select="4"/>
      </xsl:call-template>
    </text>
  </xsl:template>

  <!-- on vérifie et si c'est différent à ce moment la on écrit qu'elle est incomplete. -->
  <xsl:template name="verifier-type">
    <xsl:param name="type"/>
    <xsl:param name="attendu"/>
    <xsl:variable name="nb" select="count(/fouille/vestiges/vestige[@type=$type])"/> <!-- @type=$type permet de garder le param type -->
    <xsl:if test="$nb != $attendu">
      <tspan x="20" dy="1.4em">
        Flotte incomplète : <xsl:value-of select="$nb"/> <xsl:value-of select="$type"/>
        au lieu de <xsl:value-of select="$attendu"/>
      </tspan>
    </xsl:if>
  </xsl:template>
</xsl:stylesheet>