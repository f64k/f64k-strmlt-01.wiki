<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:metstn="urn:customs.ru:Information:SQDocuments:MinFinMetalStoneInOut:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/>
	<xsl:template name="russian_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>.<xsl:value-of select="substring($dateIn,6,2)"/>.<xsl:value-of select="substring($dateIn,1,4)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="date_time">
		<xsl:param name="dateTimeIn"/>
		<xsl:call-template name="russian_date">
			<xsl:with-param name="dateIn" select="substring($dateTimeIn,1,10)"/>
		</xsl:call-template>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring($dateTimeIn,12,5)"/>
	</xsl:template>
	<xsl:template match="metstn:MinFinMetalStoneInOut">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>
					<xsl:choose>
						<xsl:when test="metstn:DocSign = '1' ">Ответ на запрос сведений о документах государственного контроля и об оценке стоимости драгоценные металлов, оформляемых при экспорте драгоценных металлов, вывозимых с территории государства - члена Таможенного союза</xsl:when>
						<xsl:when test="metstn:DocSign = '2' ">Ответ на запрос сведений о документах государственного контроля, оформляемого при ввозе и вывозе драгоценных камней с территории государства - члена Таможенного союза</xsl:when>
						<xsl:when test="metstn:DocSign = '3' ">Ответ на запрос сведений о документах государственного контроля и об оценке стоимости товаров, содержащих драгоценные металлы и драгоценные камни, вывозимые с территории государства - члена Таможенного союза</xsl:when>
						<xsl:when test="metstn:DocSign = '5' ">Ответ на запрос сведений о документах государственного контроля, оформляемого при ввозе и вывозе драгоценных металлов и сырьевых товаров, содержащих драгоценные металлы, с территории государства - члена Таможенного союза</xsl:when>
						<xsl:otherwise>Ответ на запрос сведений о документах государственного контроля товаров, содержащих драгоценные металлы и драгоценные камни, ввозимых на территорию государства - члена Таможенного союза</xsl:otherwise>
					</xsl:choose>
				</title>
				<style type="text/css">
				body {
					background: #cccccc;
					font-family: Arial;					
				}

				div.page {
					width: 180mm;
					margin: auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
					padding-left: 20mm;
					background: #ffffff;
					border: solid 1pt #000000;
				}
				
				div.album_page {
					width: 267mm;
					margin: auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
					padding-left: 20mm;
					background: #ffffff;
					border: solid 1pt #000000;
				}

				h2 {
					text-align:center;
					font: 20 ;
					font-family: Arial;
				}
				
				.remark {
					text-align:right;
					font: 15;
					font-family: Arial;
					text-decoration: underline;
				}
				
				.header {
					font-weight: bold;
					margin-top:20px;
				}
				
				 table {
					width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
				}

				td {
					border: 1px solid gray;
					font-family: Arial;
					vertical-align:top;
				}
			</style>
			</head>
			<body>
				<div class="page">
					<xsl:choose>
						<xsl:when test="metstn:DocSign = '1' ">
							<h2>Cведения о документах государственного контроля и об оценке стоимости драгоценные металлов, оформляемых при экспорте драгоценных металлов, вывозимых с территории государства - члена Таможенного союза</h2>
						</xsl:when>
						<xsl:when test="metstn:DocSign = '2' ">
							<h2>Сведения о документах государственного контроля, оформляемого при ввозе и вывозе драгоценных камней с территории государства - члена Таможенного союза</h2>
						</xsl:when>
						<xsl:when test="metstn:DocSign = '3' ">
							<h2>Сведения о документах государственного контроля и об оценке стоимости товаров, содержащих драгоценные металлы и драгоценные камни, вывозимые с территории государства - члена Таможенного союза</h2>
						</xsl:when>
						<xsl:when test="metstn:DocSign = '5' ">
							<h2>Сведения о документах государственного контроля, оформляемого при ввозе и вывозе драгоценных металлов и сырьевых товаров, содержащих драгоценные металлы, с территории государства - члена Таможенного союза</h2>
						</xsl:when>
						<xsl:otherwise>
							<h2>Сведения о документах государственного контроля товаров, товаров, содержащих драгоценные металлы и драгоценные камни, ввозимых на территорию государства - члена Таможенного союза</h2>
						</xsl:otherwise>
					</xsl:choose>
					<p class="remark">
						<xsl:choose>
							<xsl:when test="metstn:IsCanceled='1' or metstn:IsCanceled='true' or metstn:IsCanceled='t' ">Статус документа: не действует</xsl:when>
							<xsl:when test="metstn:IsCanceled='0' or metstn:IsCanceled='false' or metstn:IsCanceled='f' ">Статус документа: действует</xsl:when>
						</xsl:choose>
					</p>
					<table border="1">
						<tbody>
							<tr>
								<th>Общие сведения</th>
								<th>Описание товара</th>
							</tr>
							<tr>
								<td>
									<xsl:if test="metstn:ControlDate">
										<span>Дата проведения госконтроля: </span>
										<span>
											<xsl:call-template name="russian_date">
												<xsl:with-param name="dateIn" select="metstn:ControlDate"/>
											</xsl:call-template>
										</span>
										<br/>
									</xsl:if>
									<span>
									Результаты проведения госконтроля: <br/>
										<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
										<xsl:value-of select="metstn:ControlResult"/>
										<br/>
									</span>
									<xsl:if test="metstn:TotalPrice">
										<span>
										Стоимость партии: 
										<xsl:value-of select="metstn:TotalPrice"/>
											<br/>
										</span>
									</xsl:if>
									<xsl:if test="metstn:TotalWeight">
										<span>
										Общий вес партии: 
										<xsl:value-of select="metstn:TotalWeight"/>
											<br/>
										</span>
									</xsl:if>
									<xsl:if test="metstn:MeasureUnitQualifier">
										<span>
										Единицы измерения массы: 
										<xsl:value-of select="metstn:MeasureUnitQualifier"/>
											<br/>
										</span>
									</xsl:if>
									<xsl:if test="metstn:PlaceCount">
										<span>
										Количество мест: 
										<xsl:value-of select="metstn:PlaceCount"/>
											<br/>
										</span>
									</xsl:if>
									<xsl:if test="metstn:PlaceCountAfterControl">
										<span>
										Количество мест после окончания гос.контроля: 
										<xsl:value-of select="metstn:PlaceCountAfterControl"/>
											<br/>
										</span>
									</xsl:if>
									<span>
										Место проведения госконтроля: 
										<xsl:value-of select="metstn:ControlPlace"/>
										<br/>
									</span>
									<span>
										Наименование страны, где проведен госконтроль: 
										<xsl:value-of select="metstn:ControlCountryName"/>
										<br/>
									</span>
									<xsl:if test="metstn:StatesOfImportExport">
										<span>
										Государства ввоза/вывоза: 
										<xsl:for-each select="metstn:StatesOfImportExport">
											<xsl:if test="position()!=1">, </xsl:if>
											<xsl:value-of select="."/>
										</xsl:for-each>
											<br/>
										</span>
									</xsl:if>
									<xsl:if test="metstn:ControlPerson">
										<span>
									   Сведения о госконтролере:
									   <xsl:for-each select="metstn:ControlPerson/*">
												<xsl:value-of select="."/>
												<xsl:if test="position()!=last()">
													<xsl:text> </xsl:text>
												</xsl:if>
											</xsl:for-each>
										</span>
									</xsl:if>
									<xsl:if test="metstn:Onlooker">
										<br/>
										<span>
									   Сведения о присутствующем лице:
									   <xsl:for-each select="metstn:Onlooker/*">
												<xsl:apply-templates select="."/>
												<xsl:if test="position()!=last()">
													<xsl:text> </xsl:text>
												</xsl:if>
											</xsl:for-each>
										</span>
									</xsl:if>
									<xsl:if test="metstn:CustomsPerson">
										<br/>
										<span>
									   Сведения о присутствующем представителе таможенного органа:
									   <xsl:for-each select="metstn:CustomsPerson/*">
												<xsl:value-of select="."/>
												<xsl:if test="position()!=last()">
													<xsl:text> </xsl:text>
												</xsl:if>
											</xsl:for-each>
										</span>
									</xsl:if>
									<xsl:if test="metstn:PermitNumber">
										<br/>
										<span>
									   Номер разрешения на переработку вне таможенной территории:
									   <xsl:value-of select="metstn:PermitNumber"/>
									   </span>
									</xsl:if>
									<xsl:if test="metstn:DiamondExportSertificate">
										<br/>
										<span>
									   Сертификат вывоза природных алмазов:
									   <xsl:for-each select="metstn:DiamondExportSertificate/*">
										   <xsl:if test="position()!=1"><xsl:text> </xsl:text></xsl:if>
										   <xsl:choose>
												<xsl:when test="contains(local-name(), 'Date')">
													<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="."/></xsl:call-template>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="."/>
												</xsl:otherwise>
											</xsl:choose>
									   </xsl:for-each>
									   </span>
									</xsl:if>
									<xsl:if test="metstn:TotalWeight">
										<br/>
										<span>
									   Общая масса:
									   <xsl:value-of select="metstn:TotalWeight"/>
									   </span>
									</xsl:if>
									<xsl:if test="metstn:TotalWeightInteger">
										<br/>
										<span>
									   Общая масса партии:
									   <xsl:value-of select="metstn:TotalWeightInteger"/>
									   </span>
									</xsl:if>
									<xsl:if test="metstn:WeightText">
										<br/>
										<span>
									   Масса товара (нетто):
									   <xsl:value-of select="metstn:WeightText"/>
									   </span>
									</xsl:if>
									<xsl:if test="metstn:CountText">
										<br/>
										<span>
									   Количество товара:
									   <xsl:value-of select="metstn:CountText"/>
									   </span>
									</xsl:if>
								</td>
								<td>
									<xsl:apply-templates select="metstn:ProductDescription"/>
								</td>
							</tr>
							<tr>
								<th style="width:50%">Акт государственного контроля</th>
								<th>Сведения о документах</th>
							</tr>
							<tr>
								<td>
									<xsl:if test="metstn:Act = false()">Данные отсутствуют</xsl:if>
									<xsl:apply-templates select="metstn:Act"/>
									<xsl:if test="metstn:ActCorrection">
										<br/>
										<span>
									   Корректировка акта государственного контроля:
									   <xsl:apply-templates select="metstn:ActCorrection"/>
									   </span>
									</xsl:if>
								</td>
								<td>
									<xsl:if test="not(metstn:AddDocument)">нет данных</xsl:if>
									<xsl:for-each select="metstn:AddDocument">
										<xsl:value-of select="cat_ru:PrDocumentName"/>
										<xsl:text> № </xsl:text>
										<xsl:value-of select="cat_ru:PrDocumentNumber"/>
										<xsl:text> от </xsl:text>
										<xsl:call-template name="russian_date">
											<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
										</xsl:call-template>
										<xsl:if test="position()!=last()">
											<br/>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<th>Сведения о драгметаллах в чистоте, грамм</th>
								<th>Сведения о самородках драгметаллов, грамм</th>
							</tr>
							<tr>
								<td>
									<xsl:if test="not(metstn:PreciousMetal)">нет данных</xsl:if>
									<xsl:for-each select="metstn:PreciousMetal">
										<xsl:for-each select="*">
											<xsl:value-of select="."/>
											<xsl:if test="position()!=last()">, </xsl:if>
										</xsl:for-each>
										<xsl:if test="position()!=last()">
											<br/>
										</xsl:if>
									</xsl:for-each>
								</td>
								<td>
									<xsl:if test="not(metstn:Nugget)">нет данных</xsl:if>
									<xsl:for-each select="metstn:Nugget">
										<xsl:for-each select="*">
											<xsl:value-of select="."/>
											<xsl:if test="position()!=last()">, </xsl:if>
										</xsl:for-each>
										<xsl:if test="position()!=last()">
											<br/>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<th>Сведения о драгоценных камнях, карат</th>
								<th/>
							</tr>
							<tr>
								<td>
									<xsl:if test="not(metstn:Gems)">нет данных</xsl:if>
									<xsl:for-each select="metstn:Gems">
										<xsl:for-each select="*">
											<xsl:value-of select="."/>
											<xsl:if test="position()!=last()">, </xsl:if>
										</xsl:for-each>
										<xsl:if test="position()!=last()">
											<br/>
										</xsl:if>
									</xsl:for-each>
								</td>
								<td>
						</td>
							</tr>
							<tr>
								<th colspan="2">Собственник</th>
							</tr>
							<tr>
								<td colspan="2">
									<xsl:apply-templates select="metstn:OwnerOrg"/>
								</td>
							</tr>
							<tr>
								<th>Импортер</th>
								<th>Экспортер</th>
							</tr>
							<tr>
								<td>
									<xsl:if test="metstn:Importer = false()">Данные отсутствуют</xsl:if>
									<xsl:apply-templates select="metstn:Importer"/>
									<xsl:if test="metstn:AgentConfirmedControl">
										<br/>
										<span>
										Представителя организации-экспортера: 
										<xsl:for-each select="metstn:AgentConfirmedControl">
											<xsl:if test="position()!=1">, </xsl:if>
											<xsl:for-each select="*">
												<xsl:if test="position()!=1"><xsl:text> </xsl:text></xsl:if>
												<xsl:value-of select="."/>
											</xsl:for-each>
										</xsl:for-each>
										</span>
									</xsl:if>
								</td>
								<td>
									<xsl:if test="metstn:Exporter = false()">Данные отсутствуют</xsl:if>
									<xsl:apply-templates select="metstn:Exporter"/>
								</td>
							</tr>
							<tr>
								<th>Грузополучатель (грузоотправитель)</th>
								<th>Организация госконтроля</th>
							</tr>
							<tr>
								<td>
									<xsl:if test="metstn:CargoHandler = false()">Данные отсутствуют</xsl:if>
									<xsl:apply-templates select="metstn:CargoHandler"/>
								</td>
								<td>
									<xsl:if test="metstn:ControlOrganization = false()">Данные отсутствуют</xsl:if>
									<xsl:apply-templates select="metstn:ControlOrganization"/>
								</td>
							</tr>
							<xsl:if test="metstn:ProductDescription/metstn:Lefttover">
								<tr>
									<th colspan="2">Остаток по квоте</th>
								</tr>
								<tr>
									<td colspan="2">
										<table class="bordered w190">
											<tbody>
												<tr>
													<td class="graphMain bordered">Количество товара</td>
													<td class="graphMain bordered">Условное обозначение ед.изм.</td>
													<td class="graphMain bordered">Код ед.изм.</td>
												</tr>
												<xsl:for-each select="metstn:ProductDescription/metstn:Lefttover">
													<tr>
														<td class="graphMain bordered">
															<xsl:value-of select="cat_ru:GoodsQuantity"/>
														</td>
														<td class="graphMain bordered">
															<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
														</td>
														<td class="graphMain bordered">
															<xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>
														</td>
													</tr>
												</xsl:for-each>
											</tbody>
										</table>
									</td>
								</tr>
							</xsl:if>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="metstn:AuthoritesDocument">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="contains(local-name(), 'Date')">
					<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="."/></xsl:call-template>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="metstn:ProductDescription">
		<span>Наименование: <xsl:value-of select="metstn:Product"/>
		</span>
		<br/>
		<xsl:if test="metstn:Weight">
			<span>Вес: <xsl:value-of select="metstn:Weight"/>
			</span>
		</xsl:if>
		<br/>
		<xsl:if test="metstn:ETNVEDCode">
			<span>Код ТН ВЭД ЕАЭС: <xsl:value-of select="metstn:ETNVEDCode"/>
			</span>
		</xsl:if>
		<br/>
		<xsl:if test="metstn:Price">
			<span>
			Контрактная стоимость: <xsl:value-of select="metstn:Price"/>
				<xsl:if test="metstn:Currency">(код валюты <xsl:value-of select="metstn:Currency"/>)</xsl:if>
			</span>
		</xsl:if>
		<br/>
		<xsl:apply-templates select="metstn:Count"/>
	</xsl:template>
	<xsl:template match="metstn:Count">
		<xsl:value-of select="cat_ru:GoodsQuantity"/>
		<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
		(код <xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>)
	</xsl:if>
	</xsl:template>
	<xsl:template match="metstn:Specification | metstn:Invoice | metstn:License | metstn:Certificate | metstn:Act | metstn:Contract | metstn:ActCorrection">
		<span>
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentNumber">
			№ <xsl:value-of select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<br/>
			<xsl:if test="cat_ru:PrDocumentDate">
			создан(о) 
			<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
				</xsl:call-template>
			</xsl:if>
		</span>
		<br/>
	</xsl:template>
	<xsl:template match="metstn:Exporter | metstn:Importer | metstn:CargoHandler | metstn:ControlOrganization | metstn:OwnerOrg">
		<xsl:if test="cat_ru:OrganizationLanguage">
		Язык заполнения: 
		<xsl:value-of select="cat_ru:OrganizationLanguage"/>
			<br/>
		</xsl:if>
		<xsl:value-of select="cat_ru:OrganizationName"/>
		<xsl:if test="cat_ru:ShortName">
			<xsl:if test="cat_ru:OrganizationName">(</xsl:if>
			<xsl:value-of select="cat_ru:ShortName"/>
			<xsl:if test="cat_ru:OrganizationName">)</xsl:if>
		</xsl:if>
		<br/>
		<xsl:choose>
			<xsl:when test="cat_ru:RFOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
			</xsl:when>
			<xsl:when test="cat_ru:RKOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
			</xsl:when>
			<xsl:when test="cat_ru:RBOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
			</xsl:when>
		</xsl:choose>
		<xsl:if test="RUScat_ru:CountryA2Code">
			<xsl:text> </xsl:text>
		Код страны:
		<xsl:value-of select="RUScat_ru:CountryA2Code"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
			<br/>
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeName">
			<br/>
			<xsl:text> </xsl:text>
		Наименование ОПФ:
		<xsl:value-of select="RUScat_ru:BusinessEntityTypeName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:UITN">
			<br/>
			<xsl:text> </xsl:text>
		УИТН:
			<xsl:apply-templates select="RUScat_ru:UITN"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PersonId">
			<br/>
			<xsl:text> </xsl:text>
		УИ ФЛ:
		<xsl:value-of select="RUScat_ru:PersonId"/>
		</xsl:if>
		<br/>
		<xsl:if test="RUScat_ru:SubjectAddressDetails">
			<span class="header">Адрес:</span>
			<br/>
			<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
				<xsl:apply-templates select="."/>
				<br/>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCard">
			<xsl:apply-templates mode="identity" select="RUScat_ru:IdentityCard"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="RUScat_ru:SubjectAddressDetails">
		<xsl:choose>
			<xsl:when test="RUScat_ru:AddressText">
				<xsl:if test="RUScat_ru:AddressKindCode">
					<xsl:choose>
						<xsl:when test="RUScat_ru:AddressKindCode='1'">Адрес регистрации: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='2'">Фактический адрес: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='3'">Почтовый адрес: </xsl:when>
						<xsl:otherwise>(код вида адреса: <xsl:value-of select="RUScat_ru:AddressKindCode"/>) </xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:value-of select="RUScat_ru:AddressText"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:variable name="last">
					<!-- надо через переменную, т.к. смещение на невыводимые KLADR, AOGUID, AOID -->
					<xsl:choose>
						<xsl:when test="local-name(*[last()])='KLADR' or local-name(*[last()])='AOGUID' or local-name(*[last()])='AOID'">
							<xsl:choose>
								<xsl:when test="RUScat_ru:KLADR and RUScat_ru:AOGUID and RUScat_ru:AOID">
									<xsl:value-of select="count(*) - 3"/>
								</xsl:when>
								<xsl:when test="(not(RUScat_ru:KLADR) and RUScat_ru:AOGUID and RUScat_ru:AOID) or (RUScat_ru:KLADR and not(RUScat_ru:AOGUID) and RUScat_ru:AOID) or (RUScat_ru:KLADR and RUScat_ru:AOGUID and not(RUScat_ru:AOID)) ">
									<xsl:value-of select="count(*) - 2"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="count(*) - 1"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="count(*)"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:for-each select="*">
					<xsl:if test="local-name()='OKTMO'">ОКТМО: </xsl:if>
					<xsl:if test="local-name()='OKATO'"> ОКАТО: </xsl:if>
					<!--xsl:if test="local-name()='KLADR'">Код КЛАДР: </xsl:if>
					<xsl:if test="local-name()='AOGUID'">Глобальный ИД по ФИАС: </xsl:if>
					<xsl:if test="local-name()='AOID'">Уникальный ИД по ФИАС: </xsl:if-->
					<xsl:if test="local-name()='TerritoryCode'">Код единицы административно - территориального деления: </xsl:if>
					<xsl:if test="local-name()='PostOfficeBoxId'">Номер а/я: </xsl:if>
					<xsl:choose>
						<xsl:when test="local-name()='AddressKindCode'">
							<xsl:choose>
								<xsl:when test=".='1'">Адрес регистрации: </xsl:when>
								<xsl:when test=".='2'">Фактический адрес: </xsl:when>
								<xsl:when test=".='3'">Почтовый адрес: </xsl:when>
								<xsl:otherwise>(код вида адреса: <xsl:value-of select="."/>) </xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:when test="local-name()='CountryCode'">
							<xsl:if test="not(../RUScat_ru:CounryName)">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=$last">, </xsl:if>
							</xsl:if>
						</xsl:when>
						<xsl:when test="local-name()='KLADR' or local-name()='AOGUID' or local-name()='AOID'">
							<!--в этом случае ничего не выводим-->
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="."/>
							<xsl:if test="position()!=$last">, </xsl:if>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<span>ОГРН: <xsl:value-of select="cat_ru:OGRN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<span>ИНН: <xsl:value-of select="cat_ru:INN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<span>	КПП: <xsl:value-of select="cat_ru:KPP"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<span>УНП: <xsl:value-of select="cat_ru:UNP"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<span>Идентификационный номер: <xsl:value-of select="cat_ru:RBIdentificationNumber"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<span>БИН: <xsl:value-of select="cat_ru:BIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<span>ИИН: <xsl:value-of select="cat_ru:IIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:for-each select="cat_ru:ITN">
			<span>	
			ИТН: 
			<xsl:value-of select="cat_ru:CategoryCode"/>/<xsl:value-of select="cat_ru:KATOCode"/>/<xsl:value-of select="cat_ru:RNN"/>
				<xsl:if test="cat_ru:ITNReserv">/<xsl:value-of select="cat_ru:ITNReserv"/>
				</xsl:if>
			</span>
			<br/>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="RUScat_ru:BusinessEntityTypeCode">Код ОПФ: <xsl:value-of select="RUScat_ru:UnifiedCode"/>
		<xsl:if test="RUScat_ru:CodeListId"> (по справ. <xsl:value-of select="RUScat_ru:CodeListId"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:UITN">
		<xsl:value-of select="RUScat_ru:UITNCode"/>
		<xsl:if test="RUScat_ru:CountryCode">&#160;(<xsl:value-of select="RUScat_ru:CountryCode"/>)</xsl:if>
	</xsl:template>
	<xsl:template mode="identity" match="*">
		<span class="header">Документ, удостоверяющий личность:</span>
		<br/>
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="contains(local-name(.), 'Date')">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="."/>
					</xsl:call-template>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
</xsl:stylesheet>
