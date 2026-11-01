<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:zags="urn:customs.ru:Information:SQDocuments:ZAGSRecSearchResponse:5.24.0">
  <!-- Шаблон для типа ZAGSRecSearchResponseType -->
  <xsl:template match="zags:ZAGSRecSearchResponse">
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
                    <b>Ответ на запрос на поиск актовой записи о перемене имени для получения сведений в объеме свидетельства о перемене имени</b>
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
              <td class="annot graphMain" style="width:50%">Идентификатор сведений, сформированный поставщиком</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="zags:IdZapros" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата, на которую сформированы сведения по поступившему запросу
              </td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="zags:RecordDate" mode="russian_date" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Количество документов в представленном файле</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="zags:KolDok" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Тип акта гражданского состояния, в отношении которого сформирован запрос
              </td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="zags:AGSType" mode="translate_number" />
              </td>
            </tr>
          </table>
          <div class="title marg-top">Сведения о государственной регистрации АГС о перемене имени, в отношении которого сформирован запрос</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Идентификатор документа</td>
                <td class="graphMain bordered">Результат обработки поступившего запроса. Принимает значения: 1 – по
            поступившему запросу сведения в ЕГР ЗАГС найдены; 2 – по поступившему запросу сведения в
            ЕГР ЗАГС отсутствуют или не переданы из региональной системы; 3 – по поступившему
            запросу нельзя однозначно определить сведения в ЕГР ЗАГС.
          </td>
                <td class="graphMain bordered">Сведения о государственной регистрации перемены имени</td>
              </tr>
              <xsl:for-each select="zags:SvedOtvetAGS">
                <xsl:apply-templates select=".">
                  <xsl:with-param name="wdth" select="$w" />
                </xsl:apply-templates>
              </xsl:for-each>
            </tbody>
          </table>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа zags:DateType -->
  <xsl:template match="zags:AktIncompleteDate">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;" />
  </xsl:template>
  <!-- Шаблон для типа zags:DateType -->
  <xsl:template match="zags:BirthDate">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;" />
  </xsl:template>
  <!-- Шаблон для типа zags:BirthPlaceType -->
  <xsl:template match="zags:BirthPlace">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Признак принадлежности адреса к территории РФ или к территории за пределами РФ. Принимает следующие значения:
            1 –  на территории РФ;
            2 –  за пределами РФ;
            3 – не классифицируемое значение.
          </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:PriznMesto" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Набор элементов адреса, представленных в свободной форме в виде текста.
          </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:AddressText" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:AdressID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Уникальный идентификационный номер</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:AdressID" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Буквенный код страны в соответствии с классификатором стран мира
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:CountryName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Полное название страны в соответствии с классификатором стран мира
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:CountryName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:RegionCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:RegionCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Region">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регион (Наименование единицы административно-территориального деления первого
            уровня)
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Region" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:District">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Район (Наименование единицы административно-территориального деления второго
            уровня)
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:District" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Town">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Город</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Town" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:City">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Населенный пункт</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:City" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:OKTMO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ОКТМО</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:OKTMO" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:DateType -->
  <xsl:template match="zags:DataDok">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;" />
  </xsl:template>
  <!-- Шаблон для типа zags:DateType -->
  <xsl:template match="zags:DocIncompleteDate">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;" />
  </xsl:template>
  <!-- Шаблон для типа zags:DokOsnType -->
  <xsl:template match="zags:DokOsn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;" />
  </xsl:template>
  <!-- Шаблон для типа cat_ru:PersonBaseType -->
  <xsl:template match="zags:FIOOtv">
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
  <!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
  <xsl:template match="zags:IdentityCard">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="RUScat_ru:IdentityCardCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код вида документа, удостоверяющего личность, в соответствии с классификатором видов документов, удостоверяющих личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:IdentityCardCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:IdentityCardName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Краткое наименование документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:IdentityCardName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:FullIdentityCardName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Полное наименование документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:FullIdentityCardName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:IdentityCardSeries">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Серия документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:IdentityCardSeries" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:IdentityCardNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:IdentityCardNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:IdentityCardDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата выдачи документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:IdentityCardDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:DocValidityDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата окончания срока, в течение которого документ имеет силу</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:DocValidityDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:OrganizationName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование организации, выдавшей документ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:OrganizationName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:IssuerCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код подразделения органа, выдавшего документ, удостоверяющий личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:IssuerCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:AuthorityId">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую документ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:AuthorityId" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="RUScat_ru:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:LegalizaciyaType -->
  <xsl:template match="zags:Legalizaciya">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:OrganLegal">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Орган, которым осуществлена легализация документа/проставлен апостиль</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:OrganLegal" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:DataLegal">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата легализации документа /проставления апостиля. Дата в формате ДД.ММ.ГГГГ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:DataLegal" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:NomerLegal">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер записи о легализации документа/номер апостиля</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:NomerLegal" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:NameChangeCertType -->
  <xsl:template match="zags:NameChangeCert">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип выданного свидетельства. Принимает значение:
            1 – первичное свидетельство   |
            2 – повторно выданное свидетельство
          </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:TipSvidet" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:DocSeries">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Серия свидетельства</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:DocSeries" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:DocNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер свидетельства</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:DocNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:DocDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата выдачи свидетельства</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:DocDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:DocIncompleteDate">
        <div class="title marg-top">Дата выдачи свидетельства по представленным документам (неполная дата)</div>
        <div>
          <xsl:apply-templates select="zags:DocIncompleteDate">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:OuterAddressType -->
  <xsl:template match="zags:OuterAddress">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Адрес места жительства за пределами Российской Федерации (текст)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:AddressText" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:FIOInfoType -->
  <xsl:template match="zags:PersonNameAfterChange">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Patronymic">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Patronymic" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:FIOInfoType -->
  <xsl:template match="zags:PersonNameBeforeChange">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Patronymic">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Patronymic" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:DateType -->
  <xsl:template match="zags:RecordIncompleteDate">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;" />
  </xsl:template>
  <!-- Шаблон для типа zags:RecordInfoType -->
  <xsl:template match="zags:RecordInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:SNILS">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">СНИЛС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:SNILS" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:OKSM">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны гражданства</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:OKSM" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:CitizenshipCountry">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Полное название страны гражданства в соответствии с классификатором стран мира
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:CitizenshipCountry" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:PersonNameBeforeChange">
        <div class="title marg-top">Сведения о лице до перемены имени</div>
        <div>
          <xsl:apply-templates select="zags:PersonNameBeforeChange">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:PersonNameAfterChange">
        <div class="title marg-top">Сведения о лице после перемены имени</div>
        <div>
          <xsl:apply-templates select="zags:PersonNameAfterChange">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:BirthDate">
        <div class="title marg-top">Дата рождения</div>
        <div>
          <xsl:apply-templates select="zags:BirthDate">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:BirthPlace">
        <div class="title marg-top">Место рождения</div>
        <div>
          <xsl:apply-templates select="zags:BirthPlace">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:RusAddressKLADR">
        <div class="title marg-top">Адрес места жительства в Российской Федерации по КЛАДР
            </div>
        <div>
          <xsl:apply-templates select="zags:RusAddressKLADR">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:RusAddressFIAS">
        <div class="title marg-top">Адрес места жительства в Российской Федерации по ФИАС (по схеме сервиса не отличается от кладр)
            </div>
        <div>
          <xsl:apply-templates select="zags:RusAddressFIAS">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:OuterAddress">
        <div class="title marg-top">Адрес места жительства за пределами Российской Федерации</div>
        <div>
          <xsl:apply-templates select="zags:OuterAddress">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Не классифицируемый адрес места жительства</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:AdrMZHKonv" />
          </td>
        </tr>
      </table>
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
  <!-- Шаблон для типа zags:RekvizInDokType -->
  <xsl:template match="zags:RekvizInDok">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:TipDok" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:NaimDokTekst">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование документа иностранного государства (текстом)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:NaimDokTekst" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Nomer">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа иностранного государства</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Nomer" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:DataKalend">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа иностранного государства</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:DataKalend" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:DataDok">
        <div class="title marg-top">Номер документа иностранного государства</div>
        <div>
          <xsl:apply-templates select="zags:DataDok">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:NaimOrgan">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование компетентного органа иностранного государства, которым составлен документ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:NaimOrgan" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:AddressType -->
  <xsl:template match="zags:RusAddressFIAS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Набор элементов адреса, представленных в свободной форме в виде текста.
          </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:AddressText" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:AdressID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Уникальный идентификационный номер</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:AdressID" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Буквенный код страны в соответствии с классификатором стран мира
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:CountryName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Полное название страны в соответствии с классификатором стран мира
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:CountryName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:RegionCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:RegionCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Region">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регион (Наименование единицы административно-территориального деления первого
            уровня)
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Region" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:District">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Район (Наименование единицы административно-территориального деления второго
            уровня)
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:District" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Town">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Город</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Town" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:City">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Населенный пункт</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:City" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:PostalCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Почтовый индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:PostalCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:StreetHouse">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Улица (Наименование элемента улично-дорожной сети городской
            инфраструктуры)
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:StreetHouse" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:House">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Обозначение дома</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:House" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Building">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Обозначение корпуса, строения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Building" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Room">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Обозначение офиса или квартиры</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Room" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:OKTMO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ОКТМО</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:OKTMO" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:AddressType -->
  <xsl:template match="zags:RusAddressKLADR">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Набор элементов адреса, представленных в свободной форме в виде текста.
          </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:AddressText" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:AdressID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Уникальный идентификационный номер</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:AdressID" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Буквенный код страны в соответствии с классификатором стран мира
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:CountryName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Полное название страны в соответствии с классификатором стран мира
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:CountryName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:RegionCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:RegionCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Region">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регион (Наименование единицы административно-территориального деления первого
            уровня)
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Region" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:District">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Район (Наименование единицы административно-территориального деления второго
            уровня)
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:District" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Town">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Город</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Town" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:City">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Населенный пункт</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:City" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:PostalCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Почтовый индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:PostalCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:StreetHouse">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Улица (Наименование элемента улично-дорожной сети городской
            инфраструктуры)
          </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:StreetHouse" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:House">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Обозначение дома</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:House" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Building">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Обозначение корпуса, строения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Building" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Room">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Обозначение офиса или квартиры</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:Room" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:OKTMO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ОКТМО</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:OKTMO" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SVedEGRRazd2Type -->
  <xsl:template match="zags:SVedEGRRazd2">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:SvUvedoml">
        <div class="title marg-top">Сведения об уведомлении о регистрации компетентным органом иностранного государства акта гражданского состояния</div>
        <div>
          <xsl:apply-templates select="zags:SvUvedoml">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:SvDokIn">
        <div class="title marg-top">Сведения о документе компетентного органа иностранного государства</div>
        <div>
          <xsl:apply-templates select="zags:SvDokIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SvDokInType -->
  <xsl:template match="zags:SvDokIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:KodOKSM">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны иностранного государства, компетентным органом которого выдан документ о факте регистрации акта гражданского состояния в отношении гражданина Российской Федерации, по справочнику ОКСМ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:KodOKSM" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование иностранного государства, компетентным органом которого выдан документ о факте регистрации акта гражданского состояния в отношении гражданина Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:NaimStrany" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:RekvizInDok">
        <div class="title marg-top">Реквизиты документа, выданного компетентным органом иностранного государства</div>
        <div>
          <xsl:apply-templates select="zags:RekvizInDok">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:YUrZnachDok">
        <div class="title marg-top">Сведения о юридической значимости документа, выданного компетентным органом иностранного государства, и его легализации</div>
        <div>
          <xsl:apply-templates select="zags:YUrZnachDok">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SvUvedomlType -->
  <xsl:template match="zags:SvUvedoml">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:KodVidUved">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Вид уведомления по справочнику СДРАГС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:KodVidUved" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:DataUved">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата подачи уведомления</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:DataUved" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата подачи уведомления</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:SposPod" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:KolListDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Количество листов в уведомлении</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:KolListDok" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:SvedZAGSUved">
        <div class="title marg-top">Сведения об органе ЗАГС Российской Федерации или консульском учреждении Российской Федерации, куда направлено уведомление о факте регистрации компетентным органом иностранного государства АГС в отношении гражданина РФ</div>
        <div>
          <xsl:apply-templates select="zags:SvedZAGSUved">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SvedOtvetAGSType -->
  <xsl:template match="zags:SvedOtvetAGS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:IdDok" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:Result" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:SvedRegPerImya">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SvedRegPerImyaType -->
  <xsl:template match="zags:SvedRegPerImya">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="zags:RazdelEGR='1'">
              <xsl:text>Первый раздел</xsl:text>
            </xsl:when>
            <xsl:when test="zags:RazdelEGR='2'">
              <xsl:text>Второй раздел</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="zags:RazdelEGR" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:NomerZapisEGR" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:NomAGSSvid" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:NomerVers" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:DataVers" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:RecordDate" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:RecordIncompleteDate">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:KodSostStat" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:ZAGS">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="zags:NameChangeCert">
            <xsl:apply-templates select="zags:NameChangeCert">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="zags:RecordInfo">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="zags:SvedRegRozhd">
            <xsl:apply-templates select="zags:SvedRegRozhd">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="zags:SVedEGRRazd2">
            <xsl:apply-templates select="zags:SVedEGRRazd2">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SvedRegRozhdType -->
  <xsl:template match="zags:SvedRegRozhd">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:ZapAktOsn">
        <div class="title marg-top">Сведения о реквизитах актовой записи гражданского состояния</div>
        <div>
          <xsl:apply-templates select="zags:ZapAktOsn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:DokOsn">
        <div class="title marg-top">Сведения о реквизитах иного документа</div>
        <div>
          <xsl:apply-templates select="zags:DokOsn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:SvedZAGSUvedType -->
  <xsl:template match="zags:SvedZAGSUved">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа ЗАГС по справочнику СОЗАГС</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:KodZAGS" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование органа ЗАГС, которым внесены сведения о документе иностранного государства, по справочнику СОЗАГС</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:NaimZAGS" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата принятия органом ЗАГС уведомления о факте регистрации компетентным органом иностранного государства АГС в отношении гражданина РФ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:DataPrinyat" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:DolzhnOtv">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должность ответственного лица, которым принято уведомления о факте регистрации компетентным органом иностранного государства АГС в отношении гражданина РФ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:DolzhnOtv" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:FIOOtv">
        <div class="title marg-top">Фамилия, имя, отчество ответственного лица, которым принято уведомления о факте регистрации компетентным органом иностранного государства АГС в отношении гражданина РФ</div>
        <div>
          <xsl:apply-templates select="zags:FIOOtv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:YUrZnachDokType -->
  <xsl:template match="zags:YUrZnachDok">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="zags:KolListDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Количество листов в копии документа, выданного компетентным органом иностранного государства</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:KolListDok" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Сведения о наличии или отсутствии оттиска печати на документе иностранного государства. Принимает значения:
            1 – есть оттиск печати на документе;
            2 – отсутствует оттиск печати на документе
          </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:SvOttiskPech" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:SvPodpTekst">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Сведения о лице, подписавшем документ иностранного государства, текст</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:SvPodpTekst" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:ZasvidDok">
        <div class="title marg-top">Сведения о нотариальном засвидетельствовании документа</div>
        <div>
          <xsl:apply-templates select="zags:ZasvidDok">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:ZasvidPerevod">
        <div class="title marg-top">Сведения о нотариальном засвидетельствовании перевода документа или подлинности подписи переводчика</div>
        <div>
          <xsl:apply-templates select="zags:ZasvidPerevod">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Сведения о необходимости легализации документа, выданного компетентным органом иностранного государства. Принимает значения:
            1 – документ легализован;
            2 – получен отказ в легализации документа;
            3 – проставлен апостиль;
            4 – легализация документа не требуется
          </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:SvLegal" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:SvOtkazLegaliz">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Причина отказа в легализации документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:SvOtkazLegaliz" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:Legalizaciya">
        <div class="title marg-top">Сведения о легализации документа /о проставлении апостиля</div>
        <div>
          <xsl:apply-templates select="zags:Legalizaciya">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:ZAGSType -->
  <xsl:template match="zags:ZAGS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование органа ЗАГС, которым произведена государственная регистрация
            акта гражданского состояния
          </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:ZAGSName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа ЗАГС</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:ZAGSCode" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:ZapAktOsnType -->
  <xsl:template match="zags:ZapAktOsn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип записи акта гражданского состояния</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:AGSType" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер записи акта гражданского состояния</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:RecordNumber" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:AktDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата составления актовой записи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:AktDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:AktIncompleteDate">
        <div class="title marg-top">Дата составления актовой записи по представленным документам (неполная дата)</div>
        <div>
          <xsl:apply-templates select="zags:AktIncompleteDate">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="zags:ZAGS">
        <div class="title marg-top">Сведения об органе ЗАГС, которым произведена государственная регистрация гражданского состояния</div>
        <div>
          <xsl:apply-templates select="zags:ZAGS">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:ZasvidDokType -->
  <xsl:template match="zags:ZasvidDok">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер в реестре нотариальных действий</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:RegNomReestrNotar" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата совершения нотариальных действий</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:DataNotarDeistv" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ФИО нотариуса</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:FIONotar" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:FIOPerevod">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ФИО переводчика</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:FIOPerevod" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:KolListDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Количество листов копии документа (перевода документа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:KolListDok" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа zags:ZasvidDokType -->
  <xsl:template match="zags:ZasvidPerevod">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер в реестре нотариальных действий</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:RegNomReestrNotar" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата совершения нотариальных действий</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:DataNotarDeistv" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ФИО нотариуса</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="zags:FIONotar" />
          </td>
        </tr>
      </table>
      <xsl:if test="zags:FIOPerevod">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ФИО переводчика</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:FIOPerevod" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="zags:KolListDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Количество листов копии документа (перевода документа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="zags:KolListDok" />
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
  <xsl:template match="//*[local-name()='ZAGSRecSearchResponse']//*" priority="-1">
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