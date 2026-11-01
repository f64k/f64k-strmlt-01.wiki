<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:debt_hop="urn:customs.ru:Information:SQDocuments:DebtHopeless:5.27.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <!-- Шаблон для типа DebtHopelessType -->
  <xsl:template match="debt_hop:DebtHopeless">
    <xsl:param name="w" select="277" />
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
                  padding: 10mm 10mm 10mm 10mm;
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
                    <b>Обмен данными о вхождении участника ВЭД в реестр безнадежных лиц</b>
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
              <td class="annot graphMain" style="width:50%">Дата формирования сведений</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="debt_hop:InfoDate" mode="russian_date" />
              </td>
            </tr>
          </table>
          <xsl:if test="debt_hop:InfoTime">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Время формирования сведений</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="substring(debt_hop:InfoTime, 1,8)" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Тип сведений</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="debt_hop:InfoKind='0'">
                    <xsl:text>включение в реестр</xsl:text>
                  </xsl:when>
                  <xsl:when test="debt_hop:InfoKind='1'">
                    <xsl:text>исключение из реестра</xsl:text>
                  </xsl:when>
                  <xsl:when test="debt_hop:InfoKind='2'">
                    <xsl:text>запрос информации по реестру</xsl:text>
                  </xsl:when>
                  <xsl:when test="debt_hop:InfoKind='3'">
                    <xsl:text>информация о реестре</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="debt_hop:InfoKind" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Происхождение сведений</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="debt_hop:OriginKind='0'">
                    <xsl:text>первичное направление сведений</xsl:text>
                  </xsl:when>
                  <xsl:when test="debt_hop:OriginKind='1'">
                    <xsl:text>внесение изменений</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="debt_hop:OriginKind" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <xsl:if test="debt_hop:Feamember">
            <div class="title marg-top">Сведения о должниках</div>
            <xsl:for-each select="debt_hop:Feamember">
			  <div class="title marg-top"><xsl:value-of select="position()"/>.</div>
			  <br/>
			  <xsl:if test="debt_hop:DebtorENT">
				  <div class="title marg-top">Сведения о юр.лице</div>
				  <xsl:apply-templates select="debt_hop:DebtorENT">
					<xsl:with-param name="wdth" select="$w" />
				  </xsl:apply-templates>
			  </xsl:if>
			  <xsl:if test="debt_hop:DebtorIP_PHYS">
				  <div class="title marg-top">Сведения об ИП/физ.лице</div>
				  <xsl:apply-templates select="debt_hop:DebtorIP_PHYS">
					<xsl:with-param name="wdth" select="$w" />
				  </xsl:apply-templates>
			  </xsl:if>
			  <xsl:if test="debt_hop:DebtReestrRecord">
				<div class="title marg-top">Сведения из реестра, заполняется на стороне АИС ЦРСВЭД</div>
				<xsl:apply-templates select="debt_hop:DebtReestrRecord">
				  <xsl:with-param name="wdth" select="$w" />
				</xsl:apply-templates>
			  </xsl:if>
			  <xsl:if test="debt_hop:HeadOrganization">
				<div class="title marg-top">Сведения об основателях/руководстве организации,заполняется на стороне АИС ЦРСВЭД</div>
				<xsl:for-each select="debt_hop:HeadOrganization">
					<xsl:if test="position()!=1"><br/></xsl:if>
					<xsl:apply-templates select=".">
					  <xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</xsl:for-each>
			  </xsl:if>
            </xsl:for-each>
          </xsl:if>
          <xsl:if test="debt_hop:DecisHopeles">
            <div class="title marg-top">Решение о включении в реестр безнадёжных лиц</div>
            <xsl:for-each select="debt_hop:DecisHopeles">
				<div class="title marg-top"><xsl:value-of select="position()"/>.</div>
				<br/>
				  <xsl:if test="debt_hop:CustomsOffice">
					<div class="title marg-top">Код и наименование таможенного органа</div>
					<xsl:apply-templates select="debt_hop:CustomsOffice">
					  <xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				  </xsl:if>
				<div class="title marg-top">Реквизиты решения о признании сумм ТП безнадежными к взысканию</div>
				  <xsl:apply-templates select="debt_hop:RequisiDecisHopeles">
					<xsl:with-param name="wdth" select="$w" />
				  </xsl:apply-templates>
				<table class="bordered">
				  <tbody>
					<tr class="title">
					  <td class="graphMain bordered">Общая сумма</td>
					  <td class="graphMain bordered">Сумма пени</td>
					  <td class="graphMain bordered">Сумма платежей</td>
					  <td class="graphMain bordered">Основание</td>
					  <td class="graphMain bordered">Дата возникновения задолженности</td>
					</tr>
					<xsl:apply-templates select=".">
					  <xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				  </tbody>
				</table>
				<div class="title marg-top">Подпись документов</div>
				  <xsl:if test="debt_hop:DocumentSignature">
					<xsl:apply-templates select="debt_hop:DocumentSignature">
					  <xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				  </xsl:if>
            </xsl:for-each>
          </xsl:if>
          <br/>
          <xsl:if test="debt_hop:ExcludeKind">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Основание исключения из реестра</td>
                <td class="value graphMain" style="width:50%">
                    <xsl:choose>
					  <xsl:when test="debt_hop:ExcludeKind='0'">
						<xsl:text>уплата таможенных, иных платежей, в отношении которых было вынесено решение</xsl:text>
					  </xsl:when>
					  <xsl:when test="debt_hop:ExcludeKind='1'">
						<xsl:text>свидетельство о смерти</xsl:text>
					  </xsl:when>
					  <xsl:when test="debt_hop:ExcludeKind='2'">
						<xsl:text>истечение 5-летнего срока нахождения лица в реестре</xsl:text>
					  </xsl:when>
					  <xsl:when test="debt_hop:ExcludeKind='3'">
						<xsl:text>отмена решения о признании безнадёжным к взысканию, в связи с ошибкой инспектора</xsl:text>
					  </xsl:when>
					  <xsl:otherwise>
						<xsl:value-of select="debt_hop:ExcludeKind" />
					  </xsl:otherwise>
					</xsl:choose>
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="debt_hop:RepresentDate">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Дата, на которую предоставляются сведения</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="debt_hop:RepresentDate" mode="russian_date" />
                </td>
              </tr>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:PersonSignatureType -->
  <xsl:template match="debt_hop:CustChiefSignature">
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
      <xsl:if test="cat_ru:IssueDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата подписания</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:IssueDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:CustomsType -->
  <xsl:template match="debt_hop:CustomsOffice">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:Code" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:OfficeName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование таможенного органа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:OfficeName" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа debt_hop:MemberInfoType -->
  <xsl:template match="debt_hop:DebtReestrRecord">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип реестра</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="debt_hop:ReestrType='0'">
                <xsl:text>Безнадёжный должник</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="debt_hop:ReestrType" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Текущее состояние</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="debt_hop:State='0'">
                <xsl:text>Действует</xsl:text>
              </xsl:when>
              <xsl:when test="debt_hop:State='1'">
                <xsl:text>Исключен</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="debt_hop:State" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата включения в реестр</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="debt_hop:IncludeOrderDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="debt_hop:ExcludeOrderDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата исключения из реестра</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:ExcludeOrderDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа debt_hop:DocumentInfoType -->
  <xsl:template match="debt_hop:DecisHopeles">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="debt_hop:TotalAmount" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="debt_hop:FineAmount" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="debt_hop:PaymentAmount" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="debt_hop:Base" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="debt_hop:DebtDate" mode="russian_date" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа debt_hop:DocumentSignatureType -->
  <xsl:template match="debt_hop:DocumentSignature">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="debt_hop:CustChiefSignature">
        <div class="title marg-top">Подпись Ф.И.О. начальника таможенного органа</div>
        <div>
          <xsl:apply-templates select="debt_hop:CustChiefSignature">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="debt_hop:ExecutiveSignature">
        <div class="title marg-top">Подпись исполнителя</div>
        <div>
          <xsl:apply-templates select="debt_hop:ExecutiveSignature">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:PersonSignatureType -->
  <xsl:template match="debt_hop:ExecutiveSignature">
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
      <xsl:if test="cat_ru:IssueDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата подписания</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:IssueDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа debt_hop:DebtorENTType -->
  <xsl:template match="debt_hop:DebtorENT">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="debt_hop:OrganizationName" />
          </td>
        </tr>
      </table>
      <xsl:if test="debt_hop:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:KPP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">КПП</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:KPP" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:ITN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИТН</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:ITN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:TaxpayerId">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Идентификатор субъекта в реестре налогоплательщиков страны регистрации налогоплательщика</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:TaxpayerId" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:RegAddress">
        <div class="title marg-top">Адрес регистрации (с возможностью указания 2х дополнительных адресов)</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Почтовый индекс</td>
              <td class="graphMain bordered">Буквенный код страны в соответствии с классификатором стран мира</td>
              <td class="graphMain bordered">Краткое название страны в соответствии с классификатором стран мира</td>
              <td class="graphMain bordered">Область (регион, штат, провинция и т.п.)</td>
              <td class="graphMain bordered">Населенный пункт</td>
              <td class="graphMain bordered">Улица, номер дома, номер офиса</td>
              <td class="graphMain bordered">Код административно-территориальной единицы в соответствии с ГК СОАТЕ (для Кыргызской Республики)</td>
              <td class="graphMain bordered">Тип адреса</td>
            </tr>
            <xsl:for-each select="debt_hop:RegAddress">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:OrganizationForm">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование организационно-правовой формы</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:OrganizationForm" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="debt_hop:CountryA2Code" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа debt_hop:DebtorIP_PHYSType -->
  <xsl:template match="debt_hop:DebtorIP_PHYS">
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
      <xsl:if test="debt_hop:PassInfo">
        <div class="title marg-top">Сведения о документе, удостоверяющем личность (с возможностью указания 1-го дополнительного документа, для бывших иностранцев)</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Код вида документа, в соответствии с классификатором</td>
              <td class="graphMain bordered">Наименование документа</td>
              <td class="graphMain bordered">Серия документа</td>
              <td class="graphMain bordered">Номер документа</td>
              <td class="graphMain bordered">Дата выдачи документа</td>
              <td class="graphMain bordered">Дата окончания срока, в течение которого документ имеет силу</td>
              <td class="graphMain bordered">Наименование организации, выдавшей документ</td>
              <td class="graphMain bordered">Код подразделения органа, выдавшего документ</td>
              <td class="graphMain bordered">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую документ</td>
              <td class="graphMain bordered">Кодовое обозначение страны</td>
              <td class="graphMain bordered">Тип документа</td>
            </tr>
            <xsl:for-each select="debt_hop:PassInfo">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:ITN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИТН</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:ITN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:TaxpayerId">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Идентификатор субъекта в реестре налогоплательщиков страны регистрации налогоплательщика</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:TaxpayerId" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:SurnameLat">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия латиницей</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:SurnameLat" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:NameLat">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя латиницей</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:NameLat" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:PatronymicLat">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество латиницей</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:PatronymicLat" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:BirthPlace">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Место рождения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:BirthPlace" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:BirthDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата рождения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:BirthDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:DeathDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата смерти</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:DeathDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:DeathPlace">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Место смерти</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:DeathPlace" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:Gender">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Пол</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="debt_hop:Gender='true' or debt_hop:Gender='1'">
                  <xsl:text>женский</xsl:text>
                </xsl:when>
                <xsl:when test="debt_hop:Gender='false' or debt_hop:Gender='0'">
                  <xsl:text>мужской</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="debt_hop:Gender" />
                </xsl:otherwise>
              </xsl:choose>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:RegAddress">
        <div class="title marg-top">Адрес регистрации (с возможностью указания 2х дополнительных адресов)</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Почтовый индекс</td>
              <td class="graphMain bordered">Буквенный код страны в соответствии с классификатором стран мира</td>
              <td class="graphMain bordered">Краткое название страны в соответствии с классификатором стран мира</td>
              <td class="graphMain bordered">Область (регион, штат, провинция и т.п.)</td>
              <td class="graphMain bordered">Населенный пункт</td>
              <td class="graphMain bordered">Улица, номер дома, номер офиса</td>
              <td class="graphMain bordered">Код административно-территориальной единицы в соответствии с ГК СОАТЕ (для Кыргызской Республики)</td>
              <td class="graphMain bordered">Тип адреса</td>
            </tr>
            <xsl:for-each select="debt_hop:RegAddress">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="debt_hop:OrganizationForm">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование организационно-правовой формы</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="debt_hop:OrganizationForm" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="debt_hop:CountryA2Code" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа debt_hop:IdentityCardType -->
  <xsl:template match="debt_hop:PassInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:IdentityCardCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:FullIdentityCardName" />
          <xsl:if test="not(catESAD_cu:FullIdentityCardName)">
			  <xsl:apply-templates select="catESAD_cu:IdentityCardName" />
		  </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:IdentityCardSeries" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:IdentityCardNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:IdentityCardDate" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:DocValidityDate" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:OrganizationName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:IssuerCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:AuthorityId" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:CountryCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:choose>
			  <xsl:when test="debt_hop:KindIdentityCard='0'">
				<xsl:text>основной</xsl:text>
			  </xsl:when>
			  <xsl:when test="debt_hop:KindIdentityCard='1'">
				<xsl:text>не основной</xsl:text>
			  </xsl:when>
			  <xsl:otherwise>
				<xsl:value-of select="debt_hop:KindIdentityCard" />
			  </xsl:otherwise>
			</xsl:choose>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа debt_hop:ExtendedAddressType -->
  <xsl:template match="debt_hop:RegAddress">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PostalCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:CountryCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:CounryName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:Region" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:City" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:StreetHouse" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:TerritoryCode" />
        </td>
        <td class="graphMain bordered">
			<xsl:choose>
			  <xsl:when test="debt_hop:KindAddress='0'">
				<xsl:text>адрес постоянной регистрации</xsl:text>
			  </xsl:when>
			  <xsl:when test="debt_hop:KindAddress='1'">
				<xsl:text>адрес фактического места нахождения</xsl:text>
			  </xsl:when>
			  <xsl:when test="debt_hop:KindAddress='2'">
				<xsl:text>адрес регистрации по месту прибывания</xsl:text>
			  </xsl:when>
			  <xsl:otherwise>
				<xsl:value-of select="debt_hop:KindAddress" />
			  </xsl:otherwise>
			</xsl:choose>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа debt_hop:HeadOrganizationType -->
  <xsl:template match="debt_hop:HeadOrganization">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
	  <xsl:if test="debt_hop:HeadName">
		<table>
		  <tr>
			<td class="annot graphMain" style="width:50%">Наименование организации/ФИО лица</td>
			<td class="value graphMain" style="width:50%">
			  <xsl:apply-templates select="debt_hop:HeadName"/>
			</td>
		  </tr>
		</table>
	  </xsl:if>
	  <xsl:if test="debt_hop:HeadType">
		<table>
		  <tr>
			<td class="annot graphMain" style="width:50%">Тип</td>
			<td class="value graphMain" style="width:50%">
			  <xsl:choose>
				<xsl:when test="debt_hop:HeadType='0'">
				  <xsl:text>Физическое лицо</xsl:text>
				</xsl:when>
				<xsl:when test="debt_hop:HeadType='1'">
				  <xsl:text>Управляющая компания</xsl:text>
				</xsl:when>
				<xsl:when test="debt_hop:HeadType='2'">
				  <xsl:text>Юридическое лицо</xsl:text>
				</xsl:when>
				<xsl:otherwise>
				  <xsl:value-of select="debt_hop:HeadType" />
				</xsl:otherwise>
			  </xsl:choose>
			</td>
		  </tr>
		</table>
	  </xsl:if>
	  <xsl:if test="debt_hop:FounderType">
		<table>
		  <tr>
			<td class="annot graphMain" style="width:50%">Признак учредителя</td>
			<td class="value graphMain" style="width:50%">
			  <xsl:choose>
				<xsl:when test="debt_hop:FounderType='0'">
				  <xsl:text>Да</xsl:text>
				</xsl:when>
				<xsl:when test="debt_hop:FounderType='1'">
				  <xsl:text>Нет</xsl:text>
				</xsl:when>
				<xsl:otherwise>
				  <xsl:value-of select="debt_hop:FounderType" />
				</xsl:otherwise>
			  </xsl:choose>
			</td>
		  </tr>
		</table>
	  </xsl:if>
	  <xsl:if test="debt_hop:INN">
		<table>
		  <tr>
			<td class="annot graphMain" style="width:50%">ИНН</td>
			<td class="value graphMain" style="width:50%">
			  <xsl:apply-templates select="debt_hop:INN"/>
			</td>
		  </tr>
		</table>
	  </xsl:if>
	  <xsl:if test="debt_hop:HeadPost">
		<table>
		  <tr>
			<td class="annot graphMain" style="width:50%">Должность</td>
			<td class="value graphMain" style="width:50%">
			  <xsl:apply-templates select="debt_hop:HeadPost"/>
			</td>
		  </tr>
		</table>
	  </xsl:if>
	  <xsl:if test="debt_hop:HeadPassInfo">
		  <div class="title marg-top">Сведения о документе, удостоверяющем личность</div>
		  <xsl:if test="debt_hop:HeadPassInfo">
			<xsl:apply-templates select="debt_hop:HeadPassInfo">
			  <xsl:with-param name="wdth" select="$w" />
			</xsl:apply-templates>
		  </xsl:if>
	  </xsl:if>
	  <xsl:if test="debt_hop:StartDate">
		<table>
		  <tr>
			<td class="annot graphMain" style="width:50%">Дата начала действия полномочий</td>
			<td class="value graphMain" style="width:50%">
			  <xsl:apply-templates select="debt_hop:StartDate" mode="russian_date"/>
			</td>
		  </tr>
		</table>
	  </xsl:if>
	  <xsl:if test="debt_hop:EndDate">
		<table>
		  <tr>
			<td class="annot graphMain" style="width:50%">Дата окончания действия полномочий</td>
			<td class="value graphMain" style="width:50%">
			  <xsl:apply-templates select="debt_hop:EndDate" mode="russian_date"/>
			</td>
		  </tr>
		</table>
	  </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа catESAD_cu:CUIdentityCardType -->
  <xsl:template match="debt_hop:HeadPassInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="catESAD_cu:IdentityCardCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код вида документа, удостоверяющего личность, в соответствии с классификатором видов документов, удостоверяющих личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:IdentityCardCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:IdentityCardName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Краткое наименование документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:IdentityCardName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:FullIdentityCardName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Полное наименование документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:FullIdentityCardName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:IdentityCardSeries">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Серия документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:IdentityCardSeries" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:IdentityCardNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:IdentityCardNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:IdentityCardDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата выдачи документа, удостоверяющего личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:IdentityCardDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:DocValidityDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата окончания срока, в течение которого документ имеет силу</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:DocValidityDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:OrganizationName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование организации, выдавшей документ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:OrganizationName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:IssuerCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код подразделения органа, выдавшего документ, удостоверяющий личность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:IssuerCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:AuthorityId">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую документ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:AuthorityId" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:DocumentBaseType -->
  <xsl:template match="debt_hop:RequisiDecisHopeles">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="cat_ru:PrDocumentName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PrDocumentName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PrDocumentNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PrDocumentNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PrDocumentDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date" />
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
  <xsl:template match="//*[local-name()='DebtHopeless']//*" priority="-1">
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