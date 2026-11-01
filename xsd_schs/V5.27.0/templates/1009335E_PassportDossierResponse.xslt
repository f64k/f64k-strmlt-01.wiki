<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:PDRes="urn:customs.ru:Information:SQDocuments:PassportDossierResponse:5.24.0">
  <!-- Шаблон для типа PassportDossierResponseType -->
  <xsl:template match="PDRes:PassportDossierResponse">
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
                    <b>Паспортное досье по установочным данным (ответ)</b>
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
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Фамилия</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="PDRes:CITIZEN_LASTNAME" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Имя</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="PDRes:CITIZEN_FIRSTNAME" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Отчество</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="PDRes:CITIZEN_GIVENNAME" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата рождения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="PDRes:CITIZEN_BIRTHDAY" mode="russian_date" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Место рождения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="PDRes:CITIZEN_BIRTHPLACE" />
              </td>
            </tr>
          </table>
          <xsl:if test="PDRes:REGION_CODE">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Код региона. В случае запроса - в качестве кода указывать четыре первые цифры кода субъекта федерации по ОКАТО</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="PDRes:REGION_CODE" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="PDRes:SNILS">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">СНИЛС</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="PDRes:SNILS" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="PDRes:DocHistory">
            <div class="title marg-top">Список ранее выданных паспортов</div>
            <div>
              <xsl:apply-templates select="PDRes:DocHistory">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="PDRes:COMMENT">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Комментарий к ответу</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="PDRes:COMMENT" />
                </td>
              </tr>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа PDRes:DocHistoryType -->
  <xsl:template match="PDRes:DocHistory">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <div class="title marg-top">Сведения о паспорте</div>
      <table class="bordered">
        <tbody>
          <tr class="title">
            <td class="graphMain bordered">Код типа паспорта</td>
            <td class="graphMain bordered">Текстовое описание типа паспорта.
01 - Паспорт гражданина РФ
02 - Паспорт гражданина СССР
03 - Заграничный паспорт гражданина РФ   </td>
            <td class="graphMain bordered">Серия</td>
            <td class="graphMain bordered">Номер</td>
            <td class="graphMain bordered">Дата выдачи</td>
            <td class="graphMain bordered">Код выдавшего подразделения</td>
            <td class="graphMain bordered">Наименование выдавшего подразделения</td>
            <td class="graphMain bordered">Статус документа. Код          </td>
            <td class="graphMain bordered">Текстовое описание статуса.
300 - Действителен
301 - Не действителен
302 - Сведениями по заданным реквизитам не располагаем   </td>
            <td class="graphMain bordered">Причина недействительности. Код </td>
            <td class="graphMain bordered">Текстовое описание причины недействительности</td>
          </tr>
          <xsl:for-each select="PDRes:PassportRecord">
            <xsl:apply-templates select=".">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:for-each>
        </tbody>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа PDRes:PassportRecordType -->
  <xsl:template match="PDRes:PassportRecord">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:DOC_TYPE" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:DOC_TYPE_TEXT" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:DOC_SERIE" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:DOC_NUMBER" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:DOC_ISSUEDATE" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:DOC_ISSUER" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:DOC_ISSUER_NAME" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:DOC_STATUS" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:DOC_STATUS_TEXT" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:INVALIDITY_REASON" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="PDRes:INVALIDITY_REASON_TEXT" />
        </td>
      </tr>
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
  <xsl:template match="//*[local-name()='PassportDossierResponse']//*" priority="-1">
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