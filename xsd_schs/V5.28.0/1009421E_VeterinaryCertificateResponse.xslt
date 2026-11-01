<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:verc="urn:customs.ru:Information:SertifDocuments:VeterinaryCertificateResponse:5.27.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа VeterinaryCertificateResponseType -->
	<xsl:template match="verc:VeterinaryCertificateResponse">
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
										<b>Ответ на запрос ветеринарного разрешения по реквизитам ветеринарного сертификата</b>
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
					<xsl:if test="cat_ru:MCD_ID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Единый регистрационный номер доверенности в формате МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:MCD_ID" />
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор цепочки обмена сообщениями</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="verc:UUID" />
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код ответа сервера</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="verc:responseCode" />
							</td>
						</tr>
					</table>
					<xsl:if test="verc:veterinaryPermitCount">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Количество ветеринарных разрешений</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="verc:veterinaryPermitCount" />
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="verc:VeterinaryPermit">
						<xsl:for-each select="verc:VeterinaryPermit">
							<div class="title marg-top">Ветеринарное разрешение №<xsl:value-of select="position()" /></div>
							<xsl:if test="verc:PermitUUID">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Идентификатор документа в системе РСХН</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:PermitUUID" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:Series">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Серия документа</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:Series" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:Number">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Номер документа</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:Number" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:Date">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Дата документа</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:Date" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:Name">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Название документа</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:Name" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:YearPermit">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Год, на который выдано разрешение</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:YearPermit" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:Decision">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Решение (разрешение или запрет)</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:Decision" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:CentralDepartment">
								<div class="title marg-top">ГУВ страны ТС, оформившее разрешения</div>
								<div>
									<xsl:apply-templates select="verc:CentralDepartment">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:vetDepartment">
								<div class="title marg-top">Ветеринарное управления субъекта страны ТС, в который следует груз</div>
								<div>
									<xsl:apply-templates select="verc:vetDepartment">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:SignedBy">
								<div class="title marg-top">Должностное лицо, ответственное за выдачу разрешения</div>
								<div>
									<xsl:apply-templates select="verc:SignedBy">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:isGeneral">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Является ли решение генеральным (общим)</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="verc:isGeneral='true' or verc:isGeneral='t' or verc:isGeneral='1'">
													<xsl:text>ДА</xsl:text>
												</xsl:when>
												<xsl:when test="verc:isGeneral='false' or verc:isGeneral='f' or verc:isGeneral='0'">
													<xsl:text>НЕТ</xsl:text>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="verc:isGeneral" />
												</xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:TransferType">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Тип операции</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="verc:TransferType=1">Ввоз (импорт на территорию ТС)</xsl:when>
												<xsl:when test="verc:TransferType=2">Вывоз (экспорт из ТС в третьи страны)</xsl:when>
												<xsl:when test="verc:TransferType=3">Транзит через территорию ТС</xsl:when>
												<xsl:otherwise>
													<xsl:apply-templates select="verc:TransferType" />
												</xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:WhichProductType">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Тип продукции</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="verc:WhichProductType=1">Мясо и мясопродукты</xsl:when>
												<xsl:when test="verc:WhichProductType=2">Корма и кормовые добавки</xsl:when>
												<xsl:when test="verc:WhichProductType=3">Живые животные</xsl:when>
												<xsl:when test="verc:WhichProductType=4">Лекарственные средства</xsl:when>
												<xsl:when test="verc:WhichProductType=5">Пищевые продукты</xsl:when>
												<xsl:when test="verc:WhichProductType=6">Непищевые продукты и другое</xsl:when>
												<xsl:when test="verc:WhichProductType=7">Рыба и морепродукты</xsl:when>
												<xsl:when test="verc:WhichProductType=8">Продукция, не требующая разрешения</xsl:when>
												<xsl:otherwise>
													<xsl:apply-templates select="verc:WhichProductType" />
												</xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:TransferPurpose">
								<div class="title marg-top">Цель ввоза/вывоза</div>
								<div>
									<xsl:apply-templates select="verc:TransferPurpose">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:BusinessEntity">
								<div class="title marg-top">Заявитель</div>
								<div>
									<xsl:apply-templates select="verc:BusinessEntity">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:OriginCountry">
								<div class="title marg-top">Страна происхождения груза</div>
								<div>
									<xsl:apply-templates select="verc:OriginCountry">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:ImportCountry">
								<div class="title marg-top">Страна-импортер</div>
								<div>
									<xsl:apply-templates select="verc:ImportCountry">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:ExportCountry">
								<div class="title marg-top">Страна-экспортер</div>
								<div>
									<xsl:apply-templates select="verc:ExportCountry">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:Supplier">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Предприятие-поставщий животных</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:Supplier" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:Recipient">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Получатель</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:Recipient" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:Mediator">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Посредник доставки груза</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:Mediator" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:CustomsClearanceRegion">
								<div class="title marg-top">Регион полного таможенного оформления</div>
								<div>
									<xsl:apply-templates select="verc:CustomsClearanceRegion">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:StoragePoint">
								<div class="title marg-top">Место хранения груза</div>
								<div>
									<xsl:apply-templates select="verc:StoragePoint">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:ShipmentPoint">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Место доставки груза</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:ShipmentPoint" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:BipListRestricted">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Ограничение списка допустимых пунктов пропуска</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="verc:isGeneral=0 or verc:isGeneral='false' or verc:isGeneral='f'">Список допустимых пунктов пропуска не ограничен (допускается транспортировка груза через любой пункт пропуска ТС)</xsl:when>
												<xsl:when test="verc:isGeneral=1 or verc:isGeneral='true' or verc:isGeneral='t'">Список допустимых пунктов пропуска ограничен (перечень приводится ниже)</xsl:when>
												<xsl:otherwise>
													<xsl:apply-templates select="verc:BipListRestricted" />
												</xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:BorderInspectonPointList">
								<div class="title marg-top">Список допустимых пунктов пропуска</div>
								<div>
									<xsl:apply-templates select="verc:BorderInspectonPointList">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:TransportTypeList/verc:TransportType">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Список допустимых типов транспорта</td>
										<td class="graphMain value" style="width:50%">
											<xsl:if test="verc:TransportTypeList/verc:TransportType = 0">Не определено</xsl:if>
											<xsl:if test="verc:TransportTypeList/verc:TransportType = 1"><xsl:if test="verc:TransportTypeList/verc:TransportType = 0">, </xsl:if>Автомобильный</xsl:if>
											<xsl:if test="verc:TransportTypeList/verc:TransportType = 2"><xsl:if test="verc:TransportTypeList/verc:TransportType = 0 or verc:TransportTypeList/verc:TransportType = 1">, </xsl:if>Железнодорожный</xsl:if>
											<xsl:if test="verc:TransportTypeList/verc:TransportType = 3"><xsl:if test="verc:TransportTypeList/verc:TransportType = 0 or verc:TransportTypeList/verc:TransportType = 1 or verc:TransportTypeList/verc:TransportType = 5">, </xsl:if>Авиатранспортьный</xsl:if>
											<xsl:if test="verc:TransportTypeList/verc:TransportType = 4"><xsl:if test="verc:TransportTypeList/verc:TransportType = 0 or verc:TransportTypeList/verc:TransportType = 1 or verc:TransportTypeList/verc:TransportType = 5 or verc:TransportTypeList/verc:TransportType = 3">, </xsl:if>Морской/речной</xsl:if>
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:CargoList">
								<div class="title marg-top">Список грузов</div>
								<div>
									<xsl:apply-templates select="verc:CargoList">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</div>
							</xsl:if>
							<xsl:if test="verc:TransferConditioinList/verc:Conditon">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Список условий транспортировки груза</td>
										<td class="value graphMain" style="width:50%">
											<xsl:for-each select="verc:TransferConditioinList/verc:Conditon">
												<xsl:value-of select="." />
												<xsl:if test="position()!=last()">
													<xsl:text>, </xsl:text>
												</xsl:if>
											</xsl:for-each>
										</td>
									</tr>
								</table>
							</xsl:if>
							<xsl:if test="verc:AddtonalInfo">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Дополнительная информация</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="verc:AddtonalInfo" />
										</td>
									</tr>
								</table>
							</xsl:if>
						</xsl:for-each>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа verc:BorderInspectonPointListType -->
	<xsl:template match="verc:BorderInspectonPointList">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:NameOne">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название допустимого пункта пропуска 1</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:NameOne" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CountryOne">
				<div class="title marg-top">Страна допустимого пункта пропуска 1</div>
				<div>
					<xsl:apply-templates select="verc:CountryOne">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:RegionOne">
				<div class="title marg-top">Регион допустимого пункта пропуска 1</div>
				<div>
					<xsl:apply-templates select="verc:RegionOne">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:AddessOne">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес допустимого пункта пропуска 1</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:AddessOne" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:NameTwo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название допустимого пункта пропуска 2</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:NameTwo" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CountryTwo">
				<div class="title marg-top">Страна допустимого пункта пропуска 2</div>
				<div>
					<xsl:apply-templates select="verc:CountryTwo">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:RegionTwo">
				<div class="title marg-top">Регион допустимого пункта пропуска 2</div>
				<div>
					<xsl:apply-templates select="verc:RegionTwo">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:AddessTwo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес допустимого пункта пропуска 2</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:AddessTwo" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:TransportType/verc:TransportType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Список допустимых типов транспорта</td>
						<td class="graphMain value" style="width:50%">
							<xsl:choose>
								<xsl:when test="verc:TransportType/verc:TransportType='0'">Не определено</xsl:when>
								<xsl:when test="verc:TransportType/verc:TransportType='1'">Автомобильный</xsl:when>
								<xsl:when test="verc:TransportType/verc:TransportType='2'">Железнодорожный</xsl:when>
								<xsl:when test="verc:TransportType/verc:TransportType='3'">Авиатранспортьный</xsl:when>
								<xsl:when test="verc:TransportType/verc:TransportType='4'">Морской/речной</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="verc:TransportType/verc:TransportType" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:BusinessEntityType -->
	<xsl:template match="verc:BusinessEntity">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:FirmName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Полное наименование хозяйствующего объекта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:FirmName" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:FIO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО хозяйствующего объекта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:FIO" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:SingleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование хозяйствующего субъекта без ОПФ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:SingleName" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:IncorpoprationForm">
				<div class="title marg-top">Организационно-правовая форма</div>
				<div>
					<xsl:apply-templates select="verc:IncorpoprationForm">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Passport">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Паспортные данные</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Passport" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер ХС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:INN" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП субъекта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:KPP" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН(ИП) субъекта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:OGRN" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Country">
				<div class="title marg-top">Страна регистрации ХС</div>
				<div>
					<xsl:apply-templates select="verc:Country">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Region">
				<div class="title marg-top">Регион регистрации ХС</div>
				<div>
					<xsl:apply-templates select="verc:Region">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Юридический адрес или адрес регистрации ХС</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="verc:Address">
								<xsl:value-of select="." />
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Type">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип ХС</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="verc:Type">
								<xsl:choose>
									<xsl:when test=".='1'">Юридическое лицо</xsl:when>
									<xsl:when test=".='2'">Физическое лицо</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="." />
									</xsl:otherwise>
								</xsl:choose>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:CargoDetailsType -->
	<xsl:template match="verc:CargoDetails">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:ProductName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование продукции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:ProductName" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:TNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ТНВЭД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:TNVEDCode" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:ProductPurpose">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Назначение продукции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:ProductPurpose" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:FormOfIssue">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Форма выпуска</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:FormOfIssue" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:ComponentComposition">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Компонентный состав</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:ComponentComposition" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наличие ГМО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="verc:GMO='true' or verc:GMO='t' or verc:GMO='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="verc:GMO='false' or verc:GMO='f' or verc:GMO='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="verc:GMO" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GMOName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование ГМО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GMOName" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:PlantComponent">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наличие компонентов растительного происхождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="verc:PlantComponent='true' or verc:PlantComponent='t' or verc:PlantComponent='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="verc:PlantComponent='false' or verc:PlantComponent='f' or verc:PlantComponent='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="verc:PlantComponent" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:AnimalComponent">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наличие компонентов животного происхождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="verc:AnimalComponent='true' or verc:AnimalComponent='t' or verc:AnimalComponent='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="verc:AnimalComponent='false' or verc:AnimalComponent='f' or verc:AnimalComponent='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="verc:AnimalComponent" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Additionalnfo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительная информация</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Additionalnfo" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:FishCatchDistrict">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Район вылова водных биоресурсов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:FishCatchDistrict" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Packing">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Упаковка, фасовка</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Packing" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:RegistrationRequired">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Требуется ли наличие обязательной регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="verc:RegistrationRequired='true' or verc:RegistrationRequired='t' or verc:RegistrationRequired='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="verc:RegistrationRequired='false' or verc:RegistrationRequired='f' or verc:RegistrationRequired='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="verc:RegistrationRequired" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:RegistrationCertifcateSeries">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер учетной серии свидетельства о регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:RegistrationCertifcateSeries" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:RegistrationCertifcateNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Регистрационный номер свидетельства о регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:RegistrationCertifcateNumber" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:RegistrationCertifcateBeginDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата начала действия свидетельства о регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:RegistrationCertifcateBeginDate" mode="russian_date" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:RegistrationCertifcateEndDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания действия свидетельства о регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:RegistrationCertifcateEndDate" mode="russian_date" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:RegistrationCertifcateUnlimited">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Cвидетельство о регистрации выдано бессрочно</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="verc:RegistrationCertifcateUnlimited='true' or verc:RegistrationCertifcateUnlimited='t' or verc:RegistrationCertifcateUnlimited='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="verc:RegistrationCertifcateUnlimited='false' or verc:RegistrationCertifcateUnlimited='f' or verc:RegistrationCertifcateUnlimited='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="verc:RegistrationCertifcateUnlimited" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:RegistrationCertifcateOwner">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кому выдано свидетельство о регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:RegistrationCertifcateOwner" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CoveredByCites">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Груз попадает под действие СИТЕС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="verc:CoveredByCites='true' or verc:CoveredByCites='t' or verc:CoveredByCites='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="verc:CoveredByCites='false' or verc:CoveredByCites='f' or verc:CoveredByCites='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="verc:CoveredByCites" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CitesDocumentUUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор документа CИТЕС в системе РСХН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:CitesDocumentUUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CitesDocumentSeries">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия документа CИТЕС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:CitesDocumentSeries" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CitesDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа CИТЕС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:CitesDocumentNumber" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CitesDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа CИТЕС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:CitesDocumentDate" mode="russian_date" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CitesDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название документа CИТЕС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:CitesDocumentName" />
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:CargoListType -->
	<xsl:template match="verc:CargoList">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CodeWithnPermit">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Шифр груза в разрешении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:CodeWithnPermit" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Product">
				<div class="title marg-top">Продукция</div>
				<div>
					<xsl:apply-templates select="verc:Product">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:SubProduct">
				<div class="title marg-top">Вид продукции</div>
				<div>
					<xsl:apply-templates select="verc:SubProduct">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:CargoAmount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Объем груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:CargoAmount" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CargoUnit">
				<div class="title marg-top">Единица измерения объема груза</div>
				<div>
					<xsl:apply-templates select="verc:CargoUnit">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:OriginCountry">
				<div class="title marg-top">Страна происхождения</div>
				<div>
					<xsl:apply-templates select="verc:OriginCountry">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:OriginRegion">
				<div class="title marg-top">Регион страны происхождения</div>
				<div>
					<xsl:apply-templates select="verc:OriginRegion">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:OriginDistrict">
				<div class="title marg-top">Район страны происхождения</div>
				<div>
					<xsl:apply-templates select="verc:OriginDistrict">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:OriginLocality">
				<div class="title marg-top">Населенный пункт происхождения</div>
				<div>
					<xsl:apply-templates select="verc:OriginLocality">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:EnterpriseList">
				<div class="title marg-top">Список предприятий</div>
				<div>
					<xsl:apply-templates select="verc:EnterpriseList">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Producer">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Предприятие-производитель текстом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Producer" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:CargoDetails">
				<div class="title marg-top">Дополнительная информация о грузе</div>
				<div>
					<xsl:apply-templates select="verc:CargoDetails">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:CargoUnitType -->
	<xsl:template match="verc:CargoUnit">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование единицы измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код единицы измерения в соответствии с Общероссийским классификатором</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Code" />
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:DepartmentType -->
	<xsl:template match="verc:CentralDepartment | verc:vetDepartment">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Country">
				<div class="title marg-top">Информация о стране</div>
				<div>
					<xsl:apply-templates select="verc:Country">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Region">
				<div class="title marg-top">Информация о регионе</div>
				<div>
					<xsl:apply-templates select="verc:Region">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Юридический адрес</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="verc:Address">
								<xsl:value-of select="." />
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:CityType -->
	<xsl:template match="verc:City">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:CountryType -->
	<xsl:template match="verc:Country | verc:CountryOne | verc:CountryTwo | verc:ExportCountry | verc:ImportCountry | verc:OriginCountry">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название региона страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Двухбуквенный код страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Code" />
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:RegionType -->
	<xsl:template match="verc:CustomsClearanceRegion | verc:OriginRegion | verc:Region | verc:RegionOne | verc:RegionTwo">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование региона страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:RegionISOCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код региона страны в соответствии с ISO 3166-2</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:RegionISOCode" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:RegionRUSCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код региона страны в соответствии с Общероссийским классификатором</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:RegionRUSCode" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Country">
				<div class="title marg-top">Информация о стране</div>
				<div>
					<xsl:apply-templates select="verc:Country">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:DistrictType -->
	<xsl:template match="verc:District | verc:OriginDistrict">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название района страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Country">
				<div class="title marg-top">Страна</div>
				<div>
					<xsl:apply-templates select="verc:Country">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Region">
				<div class="title marg-top">Регион страны</div>
				<div>
					<xsl:apply-templates select="verc:Region">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:EnterpriseListType -->
	<xsl:template match="verc:EnterpriseList">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Number">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер предприятия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="verc:Number">
								<xsl:value-of select="." />
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название предприятия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:EngName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название предприятия на английском языке</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:EngName" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Activity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Деятельность, осуществляемая предприятием</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Activity" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:EngActivity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Деятельность, осуществляемая предприятием, на английском языке</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:EngActivity" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Country">
				<div class="title marg-top">Страна расположения предприятия</div>
				<div>
					<xsl:apply-templates select="verc:Country">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Region">
				<div class="title marg-top">Регион расположения предприятия</div>
				<div>
					<xsl:apply-templates select="verc:Region">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:District">
				<div class="title marg-top">Район расположения предприятия</div>
				<div>
					<xsl:apply-templates select="verc:District">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Locality">
				<div class="title marg-top">Населенный пункт расположения предприятия</div>
				<div>
					<xsl:apply-templates select="verc:Locality">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес предприятия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Address" />
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:IncorpoprationFormType -->
	<xsl:template match="verc:IncorpoprationForm">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организационно-правовой формы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:ShortName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Короткое организационно-правовой наименование формы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:ShortName" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код организационно-правовой формы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Code" />
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:LocalityType -->
	<xsl:template match="verc:Locality | verc:OriginLocality">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название населенного пункта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Country">
				<div class="title marg-top">Страна</div>
				<div>
					<xsl:apply-templates select="verc:Country">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Region">
				<div class="title marg-top">Регион страны</div>
				<div>
					<xsl:apply-templates select="verc:Region">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:District">
				<div class="title marg-top">Район страны</div>
				<div>
					<xsl:apply-templates select="verc:District">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:City">
				<div class="title marg-top">Выестоящий населенный пункт</div>
				<div>
					<xsl:apply-templates select="verc:City">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:ProductType -->
	<xsl:template match="verc:Product">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ТНВЭД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Code" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:ProductType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип продукции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="verc:ProductType='1'">
									<xsl:text>Мясо и мясопродукты</xsl:text>
								</xsl:when>
								<xsl:when test="verc:ProductType='2'">
									<xsl:text>Корма и кормовые добавки</xsl:text>
								</xsl:when>
								<xsl:when test="verc:ProductType='3'">
									<xsl:text>Живые животные</xsl:text>
								</xsl:when>
								<xsl:when test="verc:ProductType='4'">
									<xsl:text>Лекарственные средства</xsl:text>
								</xsl:when>
								<xsl:when test="verc:ProductType='5'">
									<xsl:text>Пищевые продукты</xsl:text>
								</xsl:when>
								<xsl:when test="verc:ProductType='6'">
									<xsl:text>Непищевые продукты и другое</xsl:text>
								</xsl:when>
								<xsl:when test="verc:ProductType='7'">
									<xsl:text>Рыба и морепродукты</xsl:text>
								</xsl:when>
								<xsl:when test="verc:ProductType='8'">
									<xsl:text>Продукция, не требующая разрешения</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="verc:ProductType" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:SignedByType -->
	<xsl:template match="verc:SignedBy">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="verc:FIO" />
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Должность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="verc:JobPosition" />
					</td>
				</tr>
			</table>
			<xsl:if test="verc:Organization">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Organization" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Phone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Контактный телефон</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Phone" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Email">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес электронной почты</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Email" />
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:StoragePointType -->
	<xsl:template match="verc:StoragePoint">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название региона страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Country">
				<div class="title marg-top">Страна расположения предприятия</div>
				<div>
					<xsl:apply-templates select="verc:Country">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Region">
				<div class="title marg-top">Регион расположения предприятия</div>
				<div>
					<xsl:apply-templates select="verc:Region">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:District">
				<div class="title marg-top">Район расположения предприятия</div>
				<div>
					<xsl:apply-templates select="verc:District">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Locality">
				<div class="title marg-top">Населенный пункт расположения предприятия</div>
				<div>
					<xsl:apply-templates select="verc:Locality">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="verc:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес предприятия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Address" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:StoragePurpose">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип ХС</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="verc:StoragePurpose">
								<xsl:choose>
									<xsl:when test=".='1'">Временная передержка</xsl:when>
									<xsl:when test=".='2'">Выращивание</xsl:when>
									<xsl:when test=".='3'">Инкубирование</xsl:when>
									<xsl:when test=".='4'">Карантинирование</xsl:when>
									<xsl:when test=".='5'">Размещение</xsl:when>
									<xsl:when test=".='6'">Убой</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="." />
									</xsl:otherwise>
								</xsl:choose>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:SubProductType -->
	<xsl:template match="verc:SubProduct">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ТНВЭД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Code" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Product">
				<div class="title marg-top">Продукция, к которой относится данный вид продукции</div>
				<div>
					<xsl:apply-templates select="verc:Product">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа verc:TransferPurposeType -->
	<xsl:template match="verc:TransferPurpose">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="verc:UUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор сущности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:UUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Глобальный идентификатор для версионируемых сущностей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:GUID" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование цели</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Name" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="verc:Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код цели</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="verc:Code" />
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
	<xsl:template match="//*[local-name()='VeterinaryCertificateResponse']//*" priority="-1">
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