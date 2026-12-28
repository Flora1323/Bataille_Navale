<?xml version="1.0" encoding="UTF-8"?>
<!-- Feuille principale : assemble les trois parties -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns="http://www.w3.org/2000/svg">
  <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
  <xsl:include href="forme.xsl"/>
  <xsl:include href="regles.xsl"/>
  <xsl:include href="dessin.xsl"/>

  <!-- Tous les messages d'erreur -->
  <xsl:variable name="erreurs"> <!-- stocke tout ce que produisent les templates appelés à l'intérieur = tspan-->
    <xsl:call-template name="verifier-forme"/>
    <xsl:call-template name="verifier-regles"/>
  </xsl:variable>
  <!-- Vrai si aucune erreur -->
  <xsl:variable name="valide" select="not(normalize-space($erreurs))"/>
  <!-- test de validité, not(...) = vrai-->

  <xsl:template match="/fouille">
    <svg width="600" height="700">
      <xsl:call-template name="dessiner-grille"/>
      <xsl:choose>
        <xsl:when test="$valide">
          <text x="20" y="620" fill="green" font-size="14">Grille valide</text>
          <!-- KATY : appeler ici le template d'état de la partie -->
        </xsl:when>
        <xsl:otherwise>
          <text x="20" y="620" fill="red" font-size="14">
            <xsl:copy-of select="$erreurs"/> <!-- copy of = recopie les <tspan> stockés dans le <text> rouge-->
          </text>
        </xsl:otherwise>
      </xsl:choose>
    </svg>
  </xsl:template>
</xsl:stylesheet>
