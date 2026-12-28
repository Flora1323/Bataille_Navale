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
      <xsl:call-template name="verifier-chevauchement"/> <!-- verifie les chevauchements-->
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

  <!-- On vérifie deux cases à la même position dans deux vestiges différents.
   On regarde seulement vers l'avant pour ne pas signaler le même problème deux fois (s2 et p4, puis p4 et s2)
   Pour cela on va regarder les lignes et colonnes de chaque vestiges -->

  <xsl:template name="verifier-chevauchement">
  <xsl:for-each select="/fouille/vestiges/vestige/case"> <!-- le premier for each c'est pour recup une case -->
    <xsl:variable name="c" select="@col"/> <!-- le deuxieme for each c'est pour recup un vestige, puis on les stocks dans des variables avant d'entrer dans la boucle -->
    <xsl:variable name="l" select="@lig"/>
    <xsl:variable name="id1" select="../@id"/>
    <xsl:for-each select="../following-sibling::vestige[case[@col=$c and @lig=$l]]"> <!--  following-sibling::vestige = les vestiges qui viennent apres le mien, .. permet de remonter au vestige-->
      <tspan x="20" dy="1.4em"> <!-- [case[@col=$c and @lig=$l]] = gardes les vestiges qui contiennent une case à la même position.-->
        Chevauchement : <xsl:value-of select="$id1"/> et <xsl:value-of select="@id"/>
        sur la case <xsl:value-of select="$c"/><xsl:value-of select="$l"/>
      </tspan>
    </xsl:for-each>
  </xsl:for-each>
</xsl:template>

</xsl:stylesheet>