<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:rdrs="urn:customs.ru:Information:SQDocuments:RegistrationDossierResponse:5.26.0">
  <!-- Шаблон для типа RegistrationDossierResponseType -->
  <xsl:template match="rdrs:RegistrationDossierResponse">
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
                    <b>Запрос на получение регистрационного досье</b>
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
                <xsl:apply-templates select="rdrs:CitizenLastname" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Имя</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rdrs:CitizenFirstname" />
              </td>
            </tr>
          </table>
          <xsl:if test="rdrs:CitizenGivenname">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Отчество</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdrs:CitizenGivenname" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата рождения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rdrs:CitizenBirthday" mode="russian_date" />
              </td>
            </tr>
          </table>
          <xsl:if test="rdrs:DocId">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Идентификатор документа. Если документ имеет Серию, то Серию указывать первой.
Далее без пробелов и иных разделителей указывать номер документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdrs:DocId" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата выдачи документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rdrs:DocIssuedate" mode="russian_date" />
              </td>
            </tr>
          </table>
          <xsl:if test="rdrs:RegionCode">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Регион запроса. Используется справочник регионов (субъектов федерации).
В случае запроса - в качестве кода указывать четыре первые цифры кода субъекта федерации по ОКАТО.</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdrs:RegionCode" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Тип регистрации</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rdrs:RegType" />
              </td>
            </tr>
          </table>
          <xsl:if test="rdrs:CallbackData">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Данные автора – контакты для уточнения</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdrs:CallbackData" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rdrs:Comment">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Комментарий</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="rdrs:Comment" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rdrs:RegList">
            <div class="title marg-top">Досье: Список объектов типа «Регистрация»</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Тип регистрации</td>
                  <td class="graphMain bordered">Регион регистрации</td>
                  <td class="graphMain bordered">Район</td>
                  <td class="graphMain bordered">Населенный пункт</td>
                  <td class="graphMain bordered">Улица</td>
                  <td class="graphMain bordered">Дом</td>
                  <td class="graphMain bordered">Строение</td>
                  <td class="graphMain bordered">Корпус</td>
                  <td class="graphMain bordered">Квартира</td>
                  <td class="graphMain bordered">Комната</td>
                  <td class="graphMain bordered">Дата с</td>
                  <td class="graphMain bordered">Дата по</td>
                  <td class="graphMain bordered">Достоверность. Значения: 01 - Низкая, 02 - Средняя, 03 - Высокая</td>
                </tr>
                <xsl:for-each select="rdrs:RegList">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа rdrs:RegListType -->
  <xsl:template match="rdrs:RegList">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:RegType" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:LplaceRegion" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:LplaceDistrict" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:LplaceCity" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:LplaceStreet" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:LplaceHouse" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:LplaceBuilding" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:LplaceAssembly" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:LplaceFlat" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:LplaceRoom" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:DateFrom" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rdrs:DateTo" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="rdrs:Validity='01'">
              <xsl:text>Низкая</xsl:text>
            </xsl:when>
            <xsl:when test="rdrs:Validity='02'">
              <xsl:text>Средняя</xsl:text>
            </xsl:when>
            <xsl:when test="rdrs:Validity='03'">
              <xsl:text>Высокая</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="rdrs:Validity" />
            </xsl:otherwise>
          </xsl:choose>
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
  <xsl:template match="//*[local-name()='RegistrationDossierResponse']//*" priority="-1">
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