<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:els_leaf="urn:customs.ru:Information:ELSDocuments:ELSLeafTypes:5.21.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:dca="urn:customs.ru:DebtCustomAdministrativeOffencesResponse:5.24.0">
	<!-- Шаблон для типа DebtCustomAdministrativeOffencesResponseType -->
	<xsl:template match="dca:DebtCustomAdministrativeOffencesResponse">
		<xsl:param name="w" select="190" />
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

					div
					{white-space: normal;}

					div.page
					{margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm 10mm 10mm 20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					.marg-top
					{margin-top:5mm;}

					table
					{width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;}

					table.border tr td
					{border: 1px solid windowtext;}

					.value
					{border-bottom: solid 1px black;
					font-family: Arial;
					font-size: 11pt;
					font-style: italic;}

					.annot
					{font-family: Arial;
					font-size: 11pt;}

					.title
					{font-weight:bold;
					font-family: Arial;
					font-size: 11pt;}

					tr.title td
					{font-weight:bold;
					font-family: Arial;
					font-size: 9pt;}

					.bordered
					{border-collapse: collapse;}

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align:top;}

					td.value.graphMain
					{vertical-align:bottom;}
				</style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Ответ на запрос о задолженностях перед таможенными органами по административным штрафам в области дорожного движения</b>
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
					<div class="title marg-top">Административные правонарушения</div>
					<xsl:for-each select="dca:AdministrativeOffence">
						<div class="title marg-top" align="center">№ <xsl:value-of select="position()" /></div>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Регистрационный номер дела об АП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:CaseRegNumber" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата совершения АП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:OffenceDate" mode="russian_date" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Место совершения АП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:OffencePlace" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Состав АП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:KoAPArticle" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата вынесения постановления по делу об АП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:DecisionDate" mode="russian_date" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер постановления по делу об АП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:DecisionNumber" />
								</td>
							</tr>
						</table>
						<xsl:if test="dca:DecisionForceDate">
							<table>
								<tr>
									<td class="annot graphMain" style="width:50%">Дата вступления постановления по делу об АП в законную силу</td>
									<td class="value graphMain" style="width:50%">
										<xsl:apply-templates select="dca:DecisionForceDate" mode="russian_date" />
									</td>
								</tr>
							</table>
						</xsl:if>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Наименование таможенного или судебного органа, вынесшего постановление по делу об АП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:DecisionOrgan" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Субъект АП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:Offender" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Государственный регистрационный знак ТС</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:RegistrationPlate" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор начисления</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:SupplierBillID" />  
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Назначение платежа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:Purpose" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Сумма штрафа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:TotalAmount" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код бюджетной классификации</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:KBK" />
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код по Общероссийскому классификатору территорий муниципальных образований получателя</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dca:OKTMO" />
								</td>
							</tr>
						</table>
						<div class="title marg-top">Сведения о получателе</div>
						<xsl:apply-templates select="dca:Payee"/>
						<div class="title marg-top">Реквизиты платежа</div>
						<xsl:apply-templates select="dca:BudgetIndex"/>
						<xsl:if test="dca:DiscountSize">
							<div class="title marg-top">Условия оплаты со скидкой</div>
							<xsl:apply-templates select="dca:DiscountSize"/>
						</xsl:if>
					</xsl:for-each>
				</div>
			</body>
		</html>
	</xsl:template>

  <!-- Шаблон для типа dca:BudgetIndexType -->
  <xsl:template match="dca:BudgetIndex">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Статус плательщика</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:Status" />
          </td>
        </tr>
      </table>
      <xsl:if test="dca:PaytReason">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип платежа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="dca:PaytReason" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:TaxPeriod" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:TaxDocNumber" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:TaxDocDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа dca:DiscountSizeType -->
  <xsl:template match="dca:DiscountSize">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Процент скидки от суммы начисления</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:Value" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Срок действия скидки</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:Expiry" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа dca:PayeeType -->
  <xsl:template match="dca:Payee">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование получателя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:PayeeName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификационный номер налогоплательщика получателя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:PayeeINN" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код причины постановки на учет получателя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:PayeeKPP" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ОГРН получателя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:PayeeOGRN" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Счет получателя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:PayeeAccountNumber" />
          </td>
        </tr>
      </table>
      <xsl:if test="dca:PersonalAccount">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Лицевой счет</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="dca:PersonalAccount" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="dca:PayeeBank">
        <div class="title marg-top">Сведения о банке получателя</div>
        <div>
          <xsl:apply-templates select="dca:PayeeBank">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа dca:PayeeBankType -->
  <xsl:template match="dca:PayeeBank">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование банка получателя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:Name" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Банковский идентификационный код банка получателя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:BIK" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Корреспондентский счет банка получателя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="dca:CorrespondentBankAccount" />
          </td>
        </tr>
      </table>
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
  <xsl:template match="//*[local-name()='DebtCustomAdministrativeOffencesResponse']//*" priority="-1">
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