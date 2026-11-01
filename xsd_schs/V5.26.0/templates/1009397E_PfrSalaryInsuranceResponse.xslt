<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:pfr="urn:customs.ru:Information:SQDocuments:PfrSalaryInsuranceResponse:5.24.0">
	<!-- Шаблон для типа PfrSalaryInsuranceResponseType -->
	<xsl:template match="pfr:PfrSalaryInsuranceResponse">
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
										<b>Получение сведений о заработной плате или доходе, на который начислены страховые взносы (ответ)</b>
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
					<xsl:if test="pfr:FIO">
						<div class="title marg-top">ФИО</div>
						<div>
							<xsl:apply-templates select="pfr:FIO">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">СНИЛС</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="pfr:Snils" />
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Год, за который необходимо предоставить сведения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="pfr:Year" />
							</td>
						</tr>
					</table>
					<div class="title marg-top">Сведения о заработной плате и ином доходе</div>
					<table class="bordered">
						<tbody>
							<tr class="title" align="center">
								<td class="graphMain bordered">Месяц</td>
								<td class="graphMain bordered">Сведения о плательщике страховых взносов - страхователе</td>
								<td class="graphMain bordered">Сумма выплат и иных вознаграждений, начисленных в пользу физического лица</td>
								<td class="graphMain bordered">Из них на которые начислены страховые взносы на ОПС</td>
							</tr>
							<xsl:for-each select="pfr:Salary">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w" />
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
					<xsl:if test="pfr:TotalSum">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Итоговая сумма сведений о заработке за календарный год</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pfr:TotalSum" mode="translate_number" />
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="pfr:ChargedOfSum">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Из них на которые начислены страховые взносы на ОПС за календарный год</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pfr:ChargedOfSum" mode="translate_number" />
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>

  <!-- Шаблон для типа pfr:PersonFIOType -->
  <xsl:template match="pfr:FIO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfr:PersonSurname" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pfr:PersonName" />
          </td>
        </tr>
      </table>
      <xsl:if test="pfr:PersonMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfr:PersonMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfr:OrganizationType -->
  <xsl:template match="pfr:Insurant">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="pfr:InnUL">
		  <table>
			<tr>
			  <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
			  <td class="value graphMain" style="width:50%">
				<xsl:apply-templates select="pfr:InnUL" />
			  </td>
			</tr>
		  </table>
      </xsl:if>
      <xsl:if test="pfr:InnFL">
		  <table>
			<tr>
			  <td class="annot graphMain" style="width:50%">ИНН физического лица</td>
			  <td class="value graphMain" style="width:50%">
				<xsl:apply-templates select="pfr:InnFL" />
			  </td>
			</tr>
		  </table>
      </xsl:if>
      <xsl:if test="pfr:KPP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">КПП - Код причины постановки на учет</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfr:KPP" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="pfr:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfr:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="pfr:LegalAddress">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pfr:LegalAddress" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pfr:SalaryType -->
  <xsl:template match="pfr:Salary">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pfr:Month" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pfr:Insurant">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pfr:TotalSum" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pfr:ChargedOfSum" mode="translate_number" />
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
  <xsl:template match="//*[local-name()='PfrSalaryInsuranceResponse']//*" priority="-1">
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