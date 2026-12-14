<?xml version="1.0" encoding="UTF-8"?>
<!-- Feuille principale : assemble les trois parties -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns="http://www.w3.org/2000/svg">
  <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
  <xsl:include href="forme.xsl"/>
  <xsl:include href="regles.xsl"/>
  <xsl:include href="dessin.xsl"/>

  <xsl:template match="/fouille">
    <svg width="600" height="700">
      <xsl:call-template name="dessiner-grille"/>
      <xsl:call-template name="verifier-forme"/>
      <xsl:call-template name="verifier-regles"/>
    </svg>
  </xsl:template>
</xsl:stylesheet>
