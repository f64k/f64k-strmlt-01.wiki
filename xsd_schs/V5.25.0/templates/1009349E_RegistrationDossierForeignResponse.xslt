<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:rdfrs="urn:customs.ru:Information:SQDocuments:RegistrationDossierForeignResponse:5.24.0">
  <!-- Шаблон для типа RegistrationDossierForeignResponseType -->
  <xsl:template match="rdfrs:RegistrationDossierForeignResponse">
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
                    <b>Проверка разрешения на работу иностранного гражданина, лица без гражданства (Ответ)</b>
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
          <xsl:if test="rdfrs:Lastname">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Фамилия</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:Lastname" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Имя</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rdfrs:Firstname" />
              </td>
            </tr>
          </table>
          <xsl:if test="rdfrs:Givenname">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Отчество</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:Givenname" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата рождения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rdfrs:Birthday" mode="russian_date" />
              </td>
            </tr>
          </table>
          <xsl:if test="rdfrs:DocId">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Идентификатор документа. Если документ имеет Серию, то Серию указывать первой.
Далее без пробелов и иных разделителей указывать номер документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:DocId" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата выдачи документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rdfrs:DocIssuedate" mode="russian_date" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Государство, выдавшее документ</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rdfrs:Citizenship" />
              </td>
            </tr>
          </table>
          <xsl:if test="rdfrs:DocStatus">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Статус разрешения на работу</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:DocStatus" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rdfrs:Profession">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Профессия</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:Profession" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rdfrs:WpDocSerie">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Серия разрешения на работу</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:WpDocSerie" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rdfrs:WpDocNumber">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Номер разрешения на работу</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:WpDocNumber" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rdfrs:BDocSerie">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Серия бланка</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:BDocSerie" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rdfrs:BDocNumber">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Номер бланка</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:BDocNumber" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата выдачи</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rdfrs:QtDocDate" mode="russian_date" />
              </td>
            </tr>
          </table>
          <xsl:if test="rdfrs:Comment">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Комментарий</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdfrs:Comment" />
                </td>
              </tr>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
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
  <xsl:template match="//*[local-name()='RegistrationDossierForeignResponse']//*" priority="-1">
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