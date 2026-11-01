<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:rpaoi="urn:customs.ru:Information:SQDocuments:RosPatentAppellationOfOriginInfo:5.24.0">
	<xsl:template match="rpaoi:RosPatentAppellationOfOriginInfo">
		<html>
			<head>
				<style>
				body {
			background: #cccccc;
			}

			div
			{
			white-space: nowrap;
			}

			div.page {
			width: 180mm;
			max-width: 180mm;
			margin: 10px auto;
			margin-top: 6pt;
			margin-bottom: 6pt;
			padding: 10mm;
			padding-left: 20mm;
			background: #ffffff;
			border: solid 1pt #000000;
			page-break-after: always;
			}

			.marg-top
			{
			margin-top:5mm;
			}

			table
			{
			table-layout: fixed;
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

			.graph {
			font-family: Arial;
			font-size: 10pt;
			}

			.value
			{
			border-bottom: solid 1px black;
			vertical-align:bottom;
			}

			div.title, tr.title td { font-weight:bold;  }
			.bordered { border-collapse: collapse; }
			td.bordered
			{
				border: solid 1px windowtext;
			}

			.border_bottom
			{
			border-bottom: 1px solid black;
			}

			.graphMain
			{
			font-family: Arial;
			font-size: 11pt;
			}

			.graphLittle 
			{
			font-family: Arial;
			font-size: 7pt;
			}
	
			.graphDelim 
			{
			font-family: Arial;
			font-size: 4pt;
			}

			td.graphMain
			{
			vertical-align:top;
			}
			td.value.graphMain
			{
			vertical-align:top;
			}

			.graphHeader
			{
			font-family: Arial;
			font-size: 12pt;
			font-weight:bold;
			}

			td.graphHeader
			{
			vertical-align:top;
			}
			td.value.graphHeader
			{
			vertical-align:bottom;
			}

			.normal
			{		
			font-size: 11pt;
			font-family:Arial;
			vertical-align:top;
			}					

			.bold
			{
			font-weight: bold;
			font-family:Arial;
			font-size: 11pt;
			}		

			.italic
			{
			font-style: italic;
			font-family:Arial;
			font-size: 11pt;
			}		
			
			.delim {
				height: 7pt;
			}

			.delim_3 {
				height: 3pt;
			}
			</style>
			</head>
			<body>
				<div class="page">
					<xsl:variable name="cnt_rec" select="count(rpaoi:Record)"/>
					<table width="100%" class="graphMain">
						<tbody>
							<tr>
								<td align="center" class="graphHeader">
									<b>Сведения из Государственного реестра наименований мест происхождения товаров</b>
									<br/>
									<br/>
								</td>
							</tr>
							<!--tr>
								<td>
									<table width="100%" class="graphMain">
									<tbody>
										<tr>
								<td class="normal" width="50%">Уникальный идентификатор документа</td>
								<td class="value" width="60%"><xsl:value-of select="cat_ru:DocumentID"/></td>
							</tr>
							<xsl:if test="cat_ru:RefDocumentID">
								<tr>
									<td class="normal" width="50%">Уникальный идентификатор исходного документа</td>
									<td class="value" width="50%"><xsl:value-of select="cat_ru:RefDocumentID"/></td>
								</tr>
								<tr>
									<td class="delim"><br/></td>
								</tr>
							</xsl:if>
									</tbody>
								</table>
								</td>
							</tr-->
							<xsl:for-each select="rpaoi:Record">
								<xsl:if test="$cnt_rec &gt; 1">
									<tr>
										<td class="normal"><b>Запись № <xsl:value-of select="position()"/></b></td>
									</tr>
								</xsl:if>	
								<tr>
									<td><xsl:apply-templates select="./*"/></td>
								</tr>
								<xsl:if test="position()!=last()">
									<tr>
										<td class="normal"><span style="width: 100%;display: inline-block;border-bottom:3px solid;"> </span></td>
									</tr>
									<tr>
										<td class="normal"><br/></td>
									</tr>
								</xsl:if>
							</xsl:for-each>	
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="rpaoi:AppellationOfOriginStateRegistrationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Государственная регистрация наименования места происхождения товара</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td valign="top" width="50%" class="normal">Номер и дата государственной регистрации</td>
					<td valign="bottom" width="50%" class="value"><xsl:for-each select="rpaoi:StateRegistrationDetails"><xsl:call-template name="document"/></xsl:for-each></td>
				</tr>
				<tr>
					<td valign="top" class="normal">Неохраняемые элементы</td>
					<td valign="bottom" class="value"><xsl:value-of select="rpaoi:AppellationOfGoodsDisclaimer"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Сведения о регистрации</b><xsl:apply-templates select="rpaoi:RegistrationDetails"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:AppellationOfOriginExclusiveRightRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Предоставление исключительного права на наименование места происхождения товара</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td valign="top" width="50%" class="normal">Неохраняемые элементы</td>
					<td valign="bottom" width="50%" class="value"><xsl:value-of select="rpaoi:AppellationOfGoodsDisclaimer"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Сведения о регистрации</b><xsl:apply-templates select="rpaoi:RegistrationDetails"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:AppellationOfOriginProlongationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Продление срока действия свидетельства об исключительном праве на наименование места происхождения товара</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td valign="top" width="50%" class="normal">Дата, до которой продлен срок действия свидетельства</td>
					<td valign="bottom" width="50%" class="value"><xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="rpaoi:ProlongationDate"/></xsl:call-template></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:OwnerDetailsChangeRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Изменение наименования, фамилии, имени, отчества правообладателя и/или места нахождения или места жительства</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td valign="top" width="50%" class="normal">Сведения о правообладателе</td>
					<td valign="bottom" width="50%" class="value"><xsl:apply-templates select="rpaoi:OwnerDetails"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:CorrespondenceAddressChangeRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Изменение адреса для переписки</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td width="50%" valign="top" class="normal">Адрес для переписки</td>
					<td width="50%" valign="bottom" class="value"><xsl:apply-templates select="rpaoi:CorrespondenceAddress"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:AppellationOfOriginRightProtectionTerminationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Прекращение правовой охраны наименования места происхождения товара</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td valign="top" width="50%" class="normal">Дата прекращения правовой охраны</td>
					<td valign="bottom" width="50%" class="value"><xsl:call-template name="russian_date"><xsl:with-param select="rpaoi:ExpiryDate" name="dateIn"/></xsl:call-template>
					</td>
				</tr>
				<tr>
					<td valign="top" class="normal">Выписка из решения</td>
					<td valign="bottom" class="value"><xsl:for-each select="rpaoi:DecisionText"><xsl:value-of select="."/></xsl:for-each>
					</td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:AppellationOfOriginCertificateTerminationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Прекращение действия свидетельства об исключительном праве на наименование места происхождения товара</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>
					<td valign="top" width="50%" class="normal">Дата прекращения правовой охраны</td>
					<td valign="bottom" width="50%" class="value"><xsl:call-template name="russian_date"><xsl:with-param select="rpaoi:ExpiryDate" name="dateIn"/></xsl:call-template></td>
				</tr>
				<tr>
					<td valign="top" class="normal">Выписка из решения</td>
					<td valign="bottom" class="value"><xsl:for-each select="rpaoi:DecisionText"><xsl:value-of select="."/></xsl:for-each></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:AppellationOfOriginRightProtectionInvalidationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Признание недействительным предоставления правовой охраны наименованию места происхождения товара</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td valign="top" width="50%" class="normal">Выписка из решения</td>
					<td valign="bottom" width="50%" class="value"><xsl:for-each select="rpaoi:DecisionText"><xsl:value-of select="."/></xsl:for-each></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:AppellationOfOriginOtherChangesRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Другие изменения, относящиеся к государственной регистрации наименования места происхождения товара</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td valign="top" width="50%" class="normal">Указание об изменении или выписка из решения суда</td>
					<td valign="bottom" width="50%" class="value"><xsl:for-each select="rpaoi:Comment"><xsl:value-of select="."/></xsl:for-each></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:CorrectionRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Исправление очевидных и технических ошибок в записях Государственного реестра наименований мест происхождения товаров</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td width="50%" valign="top" class="normal">Идентификатор записи, содержащей очевидную или техническую ошибку</td>
					<td width="50%" valign="bottom" class="value"><xsl:value-of select="rpaoi:RecordErrIdentifier"/>
					</td>
				</tr>
				<tr>
					<td valign="top" class="normal">Сведения об исправлении записи</td>
					<td class="value" valign="bottom"><xsl:for-each select="rpaoi:CorrectionInfo"><xsl:value-of select="."/></xsl:for-each></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:AppellationOfOriginExclusiveRightTransferWithoutAgreementRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal"><b>Государственная регистрация перехода исключительного права на наименование места происхождения товара без договора</b></td>
				</tr>
				<tr>
					<td colspan="2"><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td valign="top" width="50%" class="normal">Сведения о правообладателе</td>
					<td valign="bottom" width="50%" class="value"><xsl:apply-templates select="rpaoi:Owner"/></td>
				</tr>
				<tr>
					<td valign="top" class="normal">Адрес для переписки</td>
					<td valign="bottom" class="value"><xsl:apply-templates select="rpaoi:CorrespondenceAddress"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td colspan="2" class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:ReceivingDuplicateRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td bgcolor="silver" class="normal"><b>Выдача дубликата свидетельства об исключительном праве на наименование места происхождения товара (свидетельства на право пользования наименованием происхождения товара)</b></td>
				</tr>
				<tr>
					<td><xsl:call-template name="BaseRecord"/></td>
				</tr>
				<tr>
					<td class="normal"><b>Актуальное состояние после внесения записи</b><xsl:apply-templates select="rpaoi:RegistrationActualState"/></td>
				</tr>
				<tr>
					<td class="delim"><br/></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template name="BaseRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<tr>
					<td width="50%" valign="top" class="normal">Идентификатор записи</td>
					<td width="50%" class="value" valign="bottom"><xsl:value-of select="rpaoi:RecordIdentifier"/>
					</td>
				</tr>
				<tr>
					<td class="normal" valign="top">Номер свидетельства</td>
					<td class="value" valign="bottom"><xsl:value-of select="rpaoi:RegistrationNumber"/></td>
				</tr>
				<xsl:if test="rpaoi:Base">
					<tr>
						<td class="normal" valign="top">Основание</td>
						<td valign="bottom" class="value"><xsl:value-of select="rpaoi:Base"/></td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:RecordFillingDate">
					<tr>
						<td class="normal" valign="top">Дата внесения записи в реестр</td>
						<td valign="bottom" class="value"><xsl:call-template name="russian_date"><xsl:with-param select="rpaoi:RecordFillingDate" name="dateIn"/></xsl:call-template></td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:PublicationDate">
					<tr>
						<td class="normal" valign="top">Дата публикации</td>
						<td valign="bottom" class="value"><xsl:call-template name="russian_date"><xsl:with-param select="rpaoi:PublicationDate" name="dateIn"/></xsl:call-template></td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:PublicationIdentifier">
					<tr>
						<td class="normal" valign="top">Номер бюллетеня</td>
						<td valign="bottom" class="value"><xsl:value-of select="rpaoi:PublicationIdentifier"/></td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:RegistrationDetails | rpaoi:RegistrationActualState">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td class="delim" colspan="2"><br/></td>
				</tr>
				<xsl:if test="rpaoi:RecordIdentifier">
					<tr>
						<td width="50%" valign="top" class="normal">Идентификатор записи (для свидетельства)</td>
						<td width="50%" valign="bottom" class="value"><xsl:value-of select="rpaoi:RecordIdentifier"/></td>
					</tr>
				</xsl:if>
				<tr>
					<td width="50%" valign="top" class="normal">Номер свидетельства/Номер государственной регистрации</td>
					<td width="50%" valign="bottom" class="value"><xsl:value-of select="rpaoi:CertificateNumber"/>
					</td>
				</tr>
				<tr>
					<td valign="top" class="normal">Наименование места происхождения товара</td>
					<td valign="bottom" class="value"><xsl:value-of select="rpaoi:AppellationOfOrigin"/></td>
				</tr>
				<xsl:if test="rpaoi:ExpiryDate">
					<tr>
						<td valign="top" class="normal">Дата истечения срока действия свидетельства</td>
						<td valign="bottom" class="value"><xsl:call-template name="russian_date"><xsl:with-param select="rpaoi:ExpiryDate" name="dateIn"/></xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:ApplicationNumber">
					<tr>
						<td valign="top" class="normal">Номер заявки</td>
						<td valign="bottom" class="value"><xsl:value-of select="rpaoi:ApplicationNumber"/></td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:ApplicationDate">
					<tr>
						<td valign="top" class="normal">Дата подачи заявки</td>
						<td valign="bottom" class="value"><xsl:call-template name="russian_date"><xsl:with-param select="rpaoi:ApplicationDate" name="dateIn"/></xsl:call-template></td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:Owner">
					<tr>
						<td valign="top" class="normal">Сведения об обладателях свидетельства</td>
						<td valign="bottom" style="text-align: justify;" class="value"><xsl:apply-templates select="rpaoi:Owner"/></td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:CorrespondenceAddress">
					<tr>
						<td valign="top" class="normal">Адрес для переписки</td>
						<td valign="bottom" style="text-align: justify;" class="value"><xsl:apply-templates select="rpaoi:CorrespondenceAddress"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:AppellationGoods">
					<tr>
						<td valign="top" class="normal">Указание товара</td>
						<td valign="bottom" class="value"><xsl:for-each select="rpaoi:AppellationGoods"><xsl:value-of select="."/></xsl:for-each></td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:AppellationGoodsDescription">
					<tr>
						<td valign="top" class="normal">Описание особых свойств товара</td>
						<td valign="bottom" class="value"><xsl:for-each select="rpaoi:AppellationGoodsDescription"><xsl:value-of select="."/></xsl:for-each></td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:AppellationPlace">
					<tr>
						<td valign="top" class="normal">Указание места происхождения (производства) товара (границы географического объекта)</td>
						<td valign="bottom" class="value"><xsl:for-each select="rpaoi:AppellationPlace"><xsl:value-of select="."/></xsl:for-each></td>
					</tr>
				</xsl:if>
				<xsl:if test="rpaoi:MarkProtect">
					<tr>
						<td valign="top" class="normal">Статус правовой охраны товароного знака</td>
						<td valign="bottom" class="value">
							<xsl:if test="rpaoi:MarkProtect='true'">Да</xsl:if>
							<xsl:if test="rpaoi:MarkProtect='false' ">Нет</xsl:if>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpaoi:Owner | rpaoi:OwnerDetails">
		<xsl:if test="rpaoi:OPF">
			<xsl:value-of select="rpaoi:OPF"/>
			<xsl:text>&#160;</xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationName">
			<xsl:for-each select="RUScat_ru:OrganizationName">
				<!--xsl:apply-templates/-->
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">
					<xsl:text>&#160;</xsl:text>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="RUScat_ru:ShortName">
			<xsl:if test="string-length(RUScat_ru:OrganizationName) &gt; 0">
				<span class="normal"> (</span>
			</xsl:if>
			<xsl:value-of select="RUScat_ru:ShortName"/>
			<xsl:if test="string-length(RUScat_ru:OrganizationName) &gt; 0">
				<span class="normal">)</span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationLanguage"><span class="normal">, </span>(<xsl:value-of select="RUScat_ru:OrganizationLanguage"/>)</xsl:if>
		<xsl:if test="RUScat_ru:RFOrganizationFeatures"><xsl:apply-templates select="RUScat_ru:RFOrganizationFeatures"/></xsl:if>
		<xsl:if test="RUScat_ru:RKOrganizationFeatures"><xsl:apply-templates select="RUScat_ru:RKOrganizationFeatures"/></xsl:if>
		<xsl:if test="RUScat_ru:RBOrganizationFeatures"><xsl:apply-templates select="RUScat_ru:RBOrganizationFeatures"/></xsl:if>
		<xsl:if test="RUScat_ru:RAOrganizationFeatures"><xsl:apply-templates select="RUScat_ru:RAOrganizationFeatures"/></xsl:if>
		<xsl:if test="RUScat_ru:KGOrganizationFeatures"><xsl:apply-templates select="RUScat_ru:KGOrganizationFeatures"/></xsl:if>
		<xsl:if test="RUScat_ru:IdentityCard"><xsl:apply-templates select="RUScat_ru:IdentityCard"/></xsl:if>
		<xsl:if test="RUScat_ru:Address">
			<xsl:for-each select="RUScat_ru:Address">
				<xsl:if test="position()=1">; 
				<span class="normal"><br/></span>
					<span class="italic">Адрес</span>
					<span class="normal">: </span>
				</xsl:if>
				<xsl:call-template name="rpaoi:CorrespondenceAddress"/>
				<xsl:if test="position()!=last()">
					<xsl:text>;</xsl:text>
					<br/>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="RUScat_ru:Contact">
			<span class="normal">
				<xsl:for-each select="RUScat_ru:Contact">
					<xsl:call-template name="RUScat_ru:Contact"/>&#160;</xsl:for-each>
			</span>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationFullDatas">
			<xsl:for-each select="RUScat_ru:OrganizationFullDatas">
				<xsl:value-of select="."/>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="position()!=last()">
			<xsl:text>;</xsl:text>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="*" name="document">
		<xsl:value-of select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:value-of select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
			</xsl:call-template>
		</xsl:if>
	</xsl:template>
	<xsl:template name="russian_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="rpaoi:CorrespondenceAddress" match="rpaoi:CorrespondenceAddress">
		<xsl:if test="RUScat_ru:PostalCode">
			<span class="normal"> </span>
			<span class="normal">
				<xsl:value-of select="RUScat_ru:PostalCode"/>
			</span>
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText or RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:KLADR or RUScat_ru:AOGUID or RUScat_ru:TerritoryCode or RUScat_ru:PostOfficeBoxId">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:CountryCode"/>
			</span>
			<xsl:if test="RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText or RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:KLADR or RUScat_ru:AOGUID or RUScat_ru:TerritoryCode or RUScat_ru:PostOfficeBoxId">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:CounryName">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:CounryName"/>
			</span>
			<xsl:if test="RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText or RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:KLADR or RUScat_ru:AOGUID or RUScat_ru:TerritoryCode or RUScat_ru:PostOfficeBoxId">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:Region">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:Region"/>
			</span>
			<xsl:if test="RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText or RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:KLADR or RUScat_ru:AOGUID or RUScat_ru:TerritoryCode or RUScat_ru:PostOfficeBoxId">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:District">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:District"/>
			</span>
			<xsl:if test="RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText or RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:KLADR or RUScat_ru:AOGUID or RUScat_ru:TerritoryCode or RUScat_ru:PostOfficeBoxId">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:Town">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:Town"/>
			</span>
			<xsl:if test="RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText or RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:KLADR or RUScat_ru:AOGUID or RUScat_ru:TerritoryCode or RUScat_ru:PostOfficeBoxId">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:City">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:City"/>
			</span>
			<xsl:if test="RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText or RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:KLADR or RUScat_ru:AOGUID or RUScat_ru:TerritoryCode or RUScat_ru:PostOfficeBoxId">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:StreetHouse">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:StreetHouse"/>
			</span>
			<xsl:if test="RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText or RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:KLADR or RUScat_ru:AOGUID or RUScat_ru:TerritoryCode or RUScat_ru:PostOfficeBoxId">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:House">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:House"/>
			</span>
			<xsl:if test="RUScat_ru:Room or RUScat_ru:AddressText ">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:Room">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:Room"/>
			</span>
			<xsl:if test="RUScat_ru:AddressText">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:TerritoryCode">
			<xsl:if test="RUScat_ru:OKTMO"> ОКТМО: <xsl:value-of select="RUScat_ru:OKTMO"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:OKATO">
				<span class="normal">, </span> ОКАТО: <xsl:value-of select="RUScat_ru:OKATO"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:TerritoryCode">
				<span class="normal">, </span> Код единицы административно-территориального деления: <xsl:value-of select="RUScat_ru:TerritoryCode"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:KLADR">
				<span class="normal">, </span> Код КЛАДР: <xsl:value-of select="RUScat_ru:KLADR"/>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:AddressText">
			<span class="normal">, </span>
			<span class="normal">
				<xsl:value-of select="RUScat_ru:AddressText"/>
			</span>
		</xsl:if>
		<xsl:if test="rpaoi:ReceiverName">
			<span class="normal">, </span>Получатель: <xsl:value-of select="rpaoi:ReceiverName"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:RFOrganizationFeatures">
		<xsl:if test="string-length(cat_ru:INN) &gt; 0 or string-length(cat_ru:KPP) &gt; 0">
			<span class="normal">, </span>
			<span class="italic">
				<xsl:if test="string-length(cat_ru:INN) &gt; 0">
					<span class="italic">ИНН</span>
				</xsl:if>
				<xsl:if test="string-length(cat_ru:INN) &gt; 0 and string-length(cat_ru:KPP) &gt; 0">
					<span class="normal">/</span>
				</xsl:if>
				<xsl:if test="string-length(cat_ru:KPP) &gt; 0">
					<span class="italic">КПП</span>
				</xsl:if>
				<span class="normal">: </span>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:value-of select="cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:if test="string-length(cat_ru:INN) &gt; 0">
				<span class="normal"> / </span>
			</xsl:if>
			<xsl:value-of select="cat_ru:KPP"/>
		</xsl:if>
		<xsl:if test="cat_ru:OGRN">
			<span class="normal">, </span>
			<span class="italic">ОГРН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:OGRN"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<span class="normal">, </span>
			<span class="italic">БИН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:BIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<xsl:if test="string-length(cat_ru:BIN) &gt; 0">
				<span class="normal"> / </span>
			</xsl:if>
			<xsl:if test="string-length(cat_ru:BIN) = 0">
				<span class="normal">, </span>
			</xsl:if>
			<span class="italic">ИИН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:IIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<span class="normal">, </span>
			<span class="italic">ИТН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:CategoryCode"/>
			<span class="normal"> / </span>
			<xsl:value-of select="cat_ru:KATOCode"/>
			<xsl:if test="cat_ru:RNN">
				<span class="normal"> / </span>
				<xsl:value-of select="cat_ru:RNN"/>
			</xsl:if>
			<xsl:if test="cat_ru:ITNReserv">
				<span class="normal"> / </span>
				<xsl:value-of select="cat_ru:ITNReserv"/>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<span class="normal">, </span>
			<span class="italic">УНП</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:UNP"/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<span class="normal">, </span>
			<span class="italic">ИНФЛ</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<span class="normal">, </span>
			<span class="italic">УНН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:UNN"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<span class="normal">, </span>
			<span class="italic">НЗОУ</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:SocialServiceNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<span class="normal">, </span>
			<span class="italic">№ справки об отсутв. НЗОУ</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<span class="italic">, ИНН(ПИН)</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:KGINN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<span class="italic">, ОКПО</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>
	<xsl:template name="Contacts">
		<span class="normal">, </span>
		<span class="italic">Контактные данные</span>
		<span class="normal">: </span>
		<xsl:variable name="temp">
			<xsl:call-template name="RUScat_ru:Contact"/>
		</xsl:variable>
		<xsl:value-of select="substring($temp,1,string-length($temp)-2)"/>
	</xsl:template>
	<xsl:template name="RUScat_ru:Contact" match="RUScat_ru:Contact">
		<xsl:if test="cat_ru:Phone">
			<span class="normal">, </span>
			<span class="italic"> Тел</span>
			<span class="normal">: </span>
			<span class="normal">
				<xsl:for-each select="cat_ru:Phone">
					<xsl:value-of select="."/>
					<span class="normal">, </span>
				</xsl:for-each>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			<span class="italic">Факс</span>
			<span class="normal">: </span>
			<span class="normal">
				<xsl:value-of select="cat_ru:Fax"/>
				<span class="normal">, </span>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:Telex">
			<span class="italic">Телекс</span>
			<span class="normal">: </span>
			<span class="normal">
				<xsl:value-of select="cat_ru:Telex"/>
				<span class="normal">, </span>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			<span class="italic">Email</span>
			<span class="normal">: </span>
			<span class="normal">
				<xsl:for-each select="cat_ru:E_mail">
					<xsl:value-of select="."/>
					<span class="normal">, </span>
				</xsl:for-each>
			</span>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:IdentityCard">
		<span class="normal">, </span>
		<span class="italic">Документ, удостоверяющий личность ФЛ</span>
		<span class="normal">: </span>
		<xsl:if test="RUScat_ru:IdentityCardCode">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:IdentityCardCode"/>
			</span>
			<span class="normal">&#160;</span>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName">
			<span class="normal">
				<xsl:value-of select="RUScat_ru:IdentityCardName"/>
			</span>
		</xsl:if>
		<xsl:if test="RUScat_ru:FullIdentityCardName">
			<xsl:if test="string-length(RUScat_ru:IdentityCardName) &gt; 0">
				<span class="normal"> (</span>
			</xsl:if>
			<span class="normal">
				<xsl:value-of select="RUScat_ru:FullIdentityCardName"/>
			</span>
			<xsl:if test="string-length(RUScat_ru:IdentityCardName) &gt; 0">
				<span class="normal">)</span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="string-length(RUScat_ru:IdentityCardSeries) &gt; 0 or string-length(RUScat_ru:IdentityCardNumber) &gt; 0">
			<span class="normal">, </span>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries">
			<span class="italic">серия</span>
			<span class="normal">: </span>
			<span class="normal">
				<xsl:value-of select="RUScat_ru:IdentityCardSeries"/>
			</span>
			<xsl:if test="string-length(RUScat_ru:IdentityCardNumber) &gt; 0">
				<span class="normal">&#160;</span>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardNumber">
			<span class="italic">№</span>
			<span class="normal">: </span>
			<span class="normal">
				<xsl:value-of select="RUScat_ru:IdentityCardNumber"/>
			</span>
		</xsl:if>
		<xsl:if test="string-length(RUScat_ru:IdentityCardDate) &gt; 0 or string-length(RUScat_ru:OrganizationName) &gt; 0">
			<!--xsl:if test="string-length(RUScat_ru:IdentityCardSeries) &gt; 0 or string-length(RUScat_ru:IdentityCardNumber) &gt; 0">
			<span class="normal">, </span>
		</xsl:if-->
			<span class="normal">, </span>
			<span class="italic">выдан</span>
			<span class="normal">: </span>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate">
			<span class="normal">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="RUScat_ru:IdentityCardDate"/>
				</xsl:call-template>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:OrganizationName">
			<span class="normal">&#160;</span>
			<span class="normal">
				<xsl:value-of select="cat_ru:OrganizationName"/>
			</span>
		</xsl:if>
		<xsl:if test="RUScat_ru:IssuerCode">
			<span class="normal">, </span>
			<span class="italic">код подразделения</span>
			<span class="normal">: </span>
			<span class="normal">
				<xsl:value-of select="RUScat_ru:IssuerCode"/>
			</span>
		</xsl:if>
		<xsl:if test="RUScat_ru:AuthorityId">
			<span class="normal">, </span>
			<span class="italic">идентификатор организации</span>
			<span class="normal">: </span>
			<span class="normal">
				<xsl:value-of select="RUScat_ru:AuthorityId"/>
			</span>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">
			<span class="normal">, </span>
			<span class="italic">страна в уд.личности</span>
			<span class="normal">: </span>
			<span class="normal">
				<xsl:value-of select="RUScat_ru:CountryCode"/>
			</span>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
