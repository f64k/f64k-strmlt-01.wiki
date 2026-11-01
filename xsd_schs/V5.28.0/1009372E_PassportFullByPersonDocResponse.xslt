<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:pfbpdr="urn:customs.ru:Information:SQDocuments:PassportFullByPersonDocResponse:5.24.0">
  <!-- Шаблон для типа PassportFullByPersonDocResponseType -->
  <xsl:template match="pfbpdr:PassportFullByPersonDocResponse">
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
                    <b>Ответ на запрос паспортного досье по установочным данным или по реквизитам документа</b>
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
          <div class="title marg-top">Паспортные данные физического лица</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Идентификатор физического лица</td>
                <td class="graphMain bordered">Паспортное досье</td>
                <td class="graphMain bordered">Комментарий</td>
              </tr>
              <xsl:for-each select="pfbpdr:PersonPassportFull">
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
  <!-- Шаблон для типа pfbpdr:BirthDateType -->
  <xsl:template match="pfbpdr:BirthDate">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полная дата рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:FullBirthDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="pfbpdr:NotFullBirthDate">
        <div class="title marg-top">Неполная дата рождения</div>
        <div>
          <xsl:apply-templates select="pfbpdr:NotFullBirthDate">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Год рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:YearBirthDate" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:BirthPlaceType -->
  <xsl:template match="pfbpdr:BirthPlace">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="pfbpdr:BirthCountry">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование страны рождения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfbpdr:BirthCountry" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="pfbpdr:BirthPlaceUnstructured">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Место рождения текстом</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfbpdr:BirthPlaceUnstructured" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:DocumentType -->
  <xsl:template match="pfbpdr:Document">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="pfbpdr:PassportRFDoc">
        <div class="title marg-top">Паспорт гражданина РФ</div>
        <div>
          <xsl:apply-templates select="pfbpdr:PassportRFDoc">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="pfbpdr:SovietPassportDoc">
        <div class="title marg-top">Паспорт гражданина CCCP</div>
        <div>
          <xsl:apply-templates select="pfbpdr:SovietPassportDoc">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="pfbpdr:InternationalPassportRFDoc">
        <div class="title marg-top">Заграничный паспорт гражданина РФ</div>
        <div>
          <xsl:apply-templates select="pfbpdr:InternationalPassportRFDoc">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:FIOType -->
  <xsl:template match="pfbpdr:FIO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:FirstName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:FamilyName" />
          </td>
        </tr>
      </table>
      <xsl:if test="pfbpdr:Patronymic">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfbpdr:Patronymic" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:InternationalPassportRFType -->
  <xsl:template match="pfbpdr:InternationalPassportRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Серия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Series" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата выдачи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:IssueDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Кем выдан</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Issuer" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:InternationalPassportRFDocType -->
  <xsl:template match="pfbpdr:InternationalPassportRFDoc">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="pfbpdr:InternationalPassportRF">
        <div class="title marg-top">Заграничный паспорт гражданина РФ</div>
        <div>
          <xsl:apply-templates select="pfbpdr:InternationalPassportRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="pfbpdr:IssuerIndex">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код выдавшего подразделения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfbpdr:IssuerIndex" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Статус документа. Справочник "Статус паспорта"</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:DocStatus" />
          </td>
        </tr>
      </table>
      <xsl:if test="pfbpdr:Invalidity">
        <div class="title marg-top">Сведения о недействительности</div>
        <div>
          <xsl:apply-templates select="pfbpdr:Invalidity">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:InvalidityType -->
  <xsl:template match="pfbpdr:Invalidity">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата, с которой недействителен</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:DateFrom" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Причина недействительности. Справочник "Причина недействительности"</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Reason" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:NotFullBirthDateType -->
  <xsl:template match="pfbpdr:NotFullBirthDate">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Месяц</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Month" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Год</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Year" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:PassportFullType -->
  <xsl:template match="pfbpdr:PassportFull">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pfbpdr:PersonData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pfbpdr:Document">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:PassportRFType -->
  <xsl:template match="pfbpdr:PassportRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Серия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Series" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата выдачи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:IssueDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Кем выдан</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Issuer" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:PassportRFDocType -->
  <xsl:template match="pfbpdr:PassportRFDoc">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="pfbpdr:PassportRF">
        <div class="title marg-top">Паспорт гражданина РФ</div>
        <div>
          <xsl:apply-templates select="pfbpdr:PassportRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код выдавшего подразделения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:IssuerIndex" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Статус документа. Справочник "Статус паспорта"</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:DocStatus" />
          </td>
        </tr>
      </table>
      <xsl:if test="pfbpdr:Invalidity">
        <div class="title marg-top">Сведения о недействительности</div>
        <div>
          <xsl:apply-templates select="pfbpdr:Invalidity">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:PersonDataType -->
  <xsl:template match="pfbpdr:PersonData">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="pfbpdr:FIO">
        <div class="title marg-top">ФИО физического лица</div>
        <div>
          <xsl:apply-templates select="pfbpdr:FIO">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="pfbpdr:Sex">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Пол</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfbpdr:Sex" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="pfbpdr:BirthDate">
        <div class="title marg-top">Дата рождения</div>
        <div>
          <xsl:apply-templates select="pfbpdr:BirthDate">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="pfbpdr:BirthPlace">
        <div class="title marg-top">Место рождения</div>
        <div>
          <xsl:apply-templates select="pfbpdr:BirthPlace">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="pfbpdr:SNILS">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">СНИЛС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfbpdr:SNILS" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="pfbpdr:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfbpdr:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:PersonPassportFullType -->
  <xsl:template match="pfbpdr:PersonPassportFull">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pfbpdr:PersonID" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pfbpdr:PassportFull">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pfbpdr:Comment" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:SovietPassportType -->
  <xsl:template match="pfbpdr:SovietPassport">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Серия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Series" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата выдачи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:IssueDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Кем выдан</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:Issuer" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfbpdr:SovietPassportDocType -->
  <xsl:template match="pfbpdr:SovietPassportDoc">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="pfbpdr:SovietPassport">
        <div class="title marg-top">Паспорт гражданина CCCP</div>
        <div>
          <xsl:apply-templates select="pfbpdr:SovietPassport">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Статус документа. Справочник "Статус паспорта"</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfbpdr:DocStatus" />
          </td>
        </tr>
      </table>
      <xsl:if test="pfbpdr:Invalidity">
        <div class="title marg-top">Сведения о недействительности</div>
        <div>
          <xsl:apply-templates select="pfbpdr:Invalidity">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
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
  <xsl:template match="//*[local-name()='PassportFullByPersonDocResponse']//*" priority="-1">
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