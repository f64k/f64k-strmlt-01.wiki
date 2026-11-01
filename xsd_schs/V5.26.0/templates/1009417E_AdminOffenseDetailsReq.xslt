<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:aod="urn:customs.ru:Information:CustomsDocuments:AdminOffenseDetailsReq:5.25.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <!-- Шаблон для типа AdminOffenseDetailsReqType -->
  <xsl:template match="aod:AdminOffenseDetailsReq">
    <xsl:param name="w" select="190" />
    <html>
      <head>
        <style>
                  body {
                  background: #cccccc;
                  }

                  div
                  {
                  white-space: normal;
                  }

                  div.page {
                  margin: 10px auto;
                  margin-top: 6pt;
                  margin-bottom: 6pt;
                  padding: 10mm 10mm 10mm 20mm;
                  background: #ffffff;
                  border: solid 1pt #000000;
                  }

                  .marg-top
                  {
                  margin-top:5mm;
                  }

                  table
                  {
                  width: 100%;
                  border: 0;
                  empty-cells: show;
                  border-collapse: collapse;
                  margin-top: 1px;
                  }

                  table.border tr td
                  {
                  border: 1px solid windowtext;
                  }

                  .value
                  {
                  border-bottom: solid 1px black;
                  font-family: Arial;
                  font-size: 11pt;
                  font-style: italic;
                  }

                  .annot
                  {
                  font-family: Arial;
                  font-size: 11pt;
                  }


                  .title
                  {
                  font-weight:bold;
                  font-family: Arial;
                  font-size: 11pt;
                  }

                  tr.title td
                  {
                  font-weight:bold;
                  font-family: Arial;
                  font-size: 9pt;
                  }



                  .bordered { border-collapse: collapse; }
                  td.bordered
                  {
                  border: solid 1px windowtext;
                  }

                  td.graphMain
                  {
                  vertical-align:top;
                  }
                  td.value.graphMain
                  {
                  vertical-align:bottom;
                  }
                </style>
      </head>
      <body>
        <div class="page" style="width: {$w}mm;">
          <table>
            <tbody>
              <tr>
                <td align="center" class="title">
                  <font size="4">
                    <b>Запрос на предоставление сведений об административных правонарушениях</b>
                  </font>
                </td>
              </tr>
            </tbody>
          </table>
          <br />
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="cat_ru:DocumentID" />
              </td>
            </tr>
          </table>
          <xsl:if test="cat_ru:RefDocumentID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="cat_ru:RefDocumentID" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="cat_ru:INNSign">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="cat_ru:INNSign" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="cat_ru:MCD_ID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Единый регистрационный номер доверенности в формате МЧД</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="cat_ru:MCD_ID" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="aod:InitiatorMnemonic">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Мнемоника контрагента</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="aod:InitiatorMnemonic" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="aod:UnicNumber">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный номер карточки АПН</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="aod:UnicNumber" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="aod:Decree">
            <div class="title marg-top">Запрос: Сведения о постановлении</div>
            <div>
              <xsl:apply-templates select="aod:Decree">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="aod:VehicleRegno">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Государственный регистрационный номер (ГРН)</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="aod:VehicleRegno" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="aod:Person">
            <div class="title marg-top">Запрос: сведения о нарушителе физическом лице</div>
            <div>
              <xsl:apply-templates select="aod:Person">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="aod:Entity">
            <div class="title marg-top">Запрос: сведения о нарушителе юридическом лице</div>
            <div>
              <xsl:apply-templates select="aod:Entity">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="aod:StagesHistory">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Выгружать историю этапов делопроизводства</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:choose>
                    <xsl:when test="aod:StagesHistory='true' or aod:StagesHistory='1'">
                      <xsl:text>ДА</xsl:text>
                    </xsl:when>
                    <xsl:when test="aod:StagesHistory='false' or aod:StagesHistory='0'">
                      <xsl:text>НЕТ</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                      <xsl:value-of select="aod:StagesHistory" />
                    </xsl:otherwise>
                  </xsl:choose>
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="aod:Reason">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Основание запроса</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="aod:Reason" />
                </td>
              </tr>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа aod:DecreeType -->
  <xsl:template match="aod:Decree">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="aod:SerNum">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Серия и номер постановления</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:SerNum" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Date">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата вынесения постановления</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Date" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа aod:EntityType -->
  <xsl:template match="aod:Entity">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="aod:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:KPP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">КПП юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:KPP" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа aod:PersonType -->
  <xsl:template match="aod:Person">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="aod:Lastname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Lastname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Firstname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Firstname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Middlename">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Middlename" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:BirthDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата рождения нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:BirthDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <xsl:template name="russian_date">
    <xsl:param name="dateIn" />
    <xsl:choose>
      <xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
        <xsl:value-of select="substring($dateIn,9,2)" />
        <xsl:text>.</xsl:text>
        <xsl:value-of select="substring($dateIn,6,2)" />
        <xsl:text>.</xsl:text>
        <xsl:value-of select="substring($dateIn,1,4)" />
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$dateIn" />
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <xsl:template match="//*[local-name()='AdminOffenseDetailsReq']//*" priority="-1">
    <xsl:variable name="xpath">
      <xsl:call-template name="get_xpath">
        <xsl:with-param name="node" select="current()" />
      </xsl:call-template>
    </xsl:variable>
    <element xml_node="{$xpath}">
      <xsl:apply-templates />
    </element>
  </xsl:template>
  <xsl:template name="get_xpath">
    <xsl:param name="node" select="." />
    <xsl:variable name="xpath">
      <xsl:for-each select="$node/ancestor-or-self::*">
        <xsl:variable name="name">
          <xsl:value-of select="name()" />
        </xsl:variable>
        <xsl:variable name="pos">
          <xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])" />
        </xsl:variable>
        <xsl:choose>
          <xsl:when test="position()=last()">
            <xsl:value-of select="concat($name,'[',$pos,']')" />
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="concat($name,'[',$pos,']','/')" />
          </xsl:otherwise>
        </xsl:choose>
      </xsl:for-each>
    </xsl:variable>
    <xsl:value-of select="$xpath" />
  </xsl:template>
  <xsl:template match="*" mode="date">
    <xsl:variable name="xpath_date">
      <xsl:call-template name="get_xpath">
        <xsl:with-param name="node" select="." />
      </xsl:call-template>
    </xsl:variable>
    <element xml_node="{$xpath_date}">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="." />
      </xsl:call-template>
    </element>
  </xsl:template>
  <xsl:template match="*" mode="russian_date">
    <xsl:variable name="xpath_date">
      <xsl:call-template name="get_xpath">
        <xsl:with-param name="node" select="." />
      </xsl:call-template>
    </xsl:variable>
    <element xml_node="{$xpath_date}">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="." />
      </xsl:call-template>
    </element>
  </xsl:template>
  <xsl:template match="*" mode="translate_number">
    <xsl:variable name="xpath_date">
      <xsl:call-template name="get_xpath">
        <xsl:with-param name="node" select="." />
      </xsl:call-template>
    </xsl:variable>
    <element xml_node="{$xpath_date}">
      <xsl:value-of select="translate(.,'.', ',')" />
    </element>
  </xsl:template>
</xsl:stylesheet>