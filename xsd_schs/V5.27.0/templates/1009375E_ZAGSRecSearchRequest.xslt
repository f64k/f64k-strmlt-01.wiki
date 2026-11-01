<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:CategoriesCust="urn:customs.ru:Categories:3.0.0" xmlns:zags="urn:customs.ru:Information:SQDocuments:ZAGSRecSearchRequest:5.24.0">
  <!-- Шаблон для типа ZAGSRecSearchRequestType -->
  <xsl:template match="zags:ZAGSRecSearchRequest">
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
                    <b>Предоставление из ЕГР ЗАГС сведений об актах гражданского состояния (запрос)</b>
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
          <xsl:if test="zags:RequestType">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Тип запрашиваемой формы ответа на запрос</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="zags:RequestType" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Количество документов в представленном файле</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="zags:KolDok" />
              </td>
            </tr>
          </table>
          <xsl:if test="zags:SvedOsn">
            <div class="title marg-top">Сведения о нормативно-правовых основаниях запрашивающей стороны для получения сведений из ЕГР ЗАГС</div>
            <div>
              <xsl:apply-templates select="zags:SvedOsn">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Идентификатор документа GUID</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="zags:IdDok" />
              </td>
            </tr>
          </table>
          <xsl:if test="zags:SvedAGS">
            <div class="title marg-top">Сведения о государственной регистрации АГС, в отношении которого сформирован запрос</div>
            <div>
              <xsl:apply-templates select="zags:SvedAGS">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="zags:SvedFL">
            <div class="title marg-top">Сведения о физическом лице, в отношении которого сформирован запрос</div>
            <div>
              <xsl:apply-templates select="zags:SvedFL">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="zags:RegionRegAGS">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Субъект Российской Федерации, где зарегистрирован акт гражданского состояния. Паттерн [0-9]{2}
                Принимает значения в соответствии со справочником «Коды субъектов Российской Федерации» (ССРФ).
              </td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="zags:RegionRegAGS" />
                </td>
              </tr>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа zags:IdentityCardType -->
  <xsl:template match="zags:IdentityCard">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:IdentityCardCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код вида документа, удостоверяющего личность, в соответствии с классификатором видов документов, удостоверяющих личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:IdentityCardCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:IdentityCardSeries">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Серия документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:IdentityCardSeries" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер документа, удостоверяющего личность</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:IdentityCardNumber" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:IdentityCardDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата выдачи документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:IdentityCardDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:DocValidityDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата окончания срока, в течение которого документ имеет силу</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:DocValidityDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:OrganizationName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование организации, выдавшей документ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:OrganizationName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:IssuerCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код подразделения органа, выдавшего документ, удостоверяющий личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:IssuerCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:AuthorityId">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую документ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:AuthorityId" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:PersonBaseType -->
  <xsl:template match="zags:PersonName">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:PersonSurname" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:PersonName" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:PersonMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PersonMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PersonPost">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PersonPost" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SvedAGSType -->
  <xsl:template match="zags:SvedAGS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер записи акта гражданского состояния</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:RecordNumber" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата составления записи акта гражданского состояния</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:RecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование органа ЗАГС, которым произведена государственная регистрация акта гражданского состояния</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="zags:ZAGSName">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="zags:ZAGSCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код органа ЗАГС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:ZAGSCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SvedFLType -->
  <xsl:template match="zags:SvedFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип сведений о фамилии, имени, отчестве указанные в запросе. Принимает значение:
            1- ФИО до перемены имени;
            2- ФИО после перемены имени.
          </td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="zags:TipFIO='1'">
                <xsl:text>ФИО до перемены имени</xsl:text>
              </xsl:when>
              <xsl:when test="zags:TipFIO='2'">
                <xsl:text>ФИО после перемены имени</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="zags:TipFIO" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <xsl:if test="zags:PersonName">
        <div class="title marg-top">ФИО</div>
        <div>
          <xsl:apply-templates select="zags:PersonName">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:PersonBirthDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Год рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:PersonBirthDateYear" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Год и месяц рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:PersonBirthDateYearMonth" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:SNILS">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">СИНЛС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:SNILS" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:INNFL">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН физического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:INNFL" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:IdentityCard">
        <div class="title marg-top">Сведения о документе, удостоверяющем личность</div>
        <div>
          <xsl:apply-templates select="zags:IdentityCard">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SvedOsnType -->
  <xsl:template match="zags:SvedOsn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код нормативно-правового основания для получения сведений из ЕГР ЗАГС по справочнику СНПОСН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:KodNormOsn" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:SvedDokOsn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Сведения об организационно-распорядительном документе, подтверждающем основания для запроса сведений из ЕГР ЗАГС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:SvedDokOsn" />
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
  <xsl:template match="//*[local-name()='ZAGSRecSearchRequest']//*" priority="-1">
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