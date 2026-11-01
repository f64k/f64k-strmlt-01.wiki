<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:iareqv="urn:customs.ru:Information:SQDocuments:InspectionActReqVeterin:5.26.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
	<!-- Шаблон для типа InspectionActReqVeterinType -->
	<xsl:template match="iareqv:InspectionActReqVeterin">
		<xsl:param name="w" select="210"/>
		<html>
			<head>
				<style>
                  body {
                  background: #cccccc;
                  font-family: Arial;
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
                  
                  .inlinetable
					{
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					display:-moz-inline-stack;/*Firefox 2*/
					display:inline-table; /*Хорошие браузеры*/
					_overflow:hidden;/*IE6, IE7*/
					*zoom:1;/*включаем hasLayout для IE6, IE7*/
					*display:inline;/*при hasLayout true display:inline в IE6, IE7 ведёт себя как display:inline-block*/	
					text-indent: 0;
					vertical-align: top;
					align: center;
					text-align: center;
					}
				.descr{
					font-size: 8pt;
					text-align: center;
					vertical-align:top;
					}
					.borderBottom{
						border-bottom: 1px solid black;
					}
                </style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr align="center">
								<td>
									Уполномоченный орган государства - члена Евразийского экономического союза
								</td>
							</tr>
							<tr align="center">
								<td class="borderBottom">
									<xsl:apply-templates select="iareqv:AuthorizedOrganization/iareqv:Customs" mode="customs"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>Адрес </xsl:text>
									<xsl:apply-templates select="iareqv:AuthorizedOrganization/iareqv:Address" mode="address"/>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>Телефон </xsl:text>
									<xsl:apply-templates select="iareqv:AuthorizedOrganization/iareqv:Phone"/>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>E-mail </xsl:text>
									<xsl:apply-templates select="iareqv:AuthorizedOrganization/iareqv:E_Mail"/>
								</td>
							</tr>
						</tbody>
					</table>
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Акт санитарно-ветеринарного досмотра</b>
									</font>
									<br/>
									<xsl:text>№ </xsl:text>
									<xsl:apply-templates select="iareqv:Act/iareqv:DocNumber"/>
								</td>
							</tr>
							<tr>
								<td align="right">
									<xsl:apply-templates select="iareqv:Act/iareqv:DocDate" mode="russian_date_month"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<xsl:text>Настоящий акт составлен</xsl:text>
					<table class="inlinetable" style="width: 100%;">
						<tbody>
							<tr align="center">
								<td class="value" width="100%">
									<xsl:apply-templates select="iareqv:CustomsPerson" mode="PostFIO"/>
									<br/>
								</td>
							</tr>
							<tr align="center">
								<td class="descr" width="100%">
									<xsl:text>(должность, Ф.И.О.)</xsl:text>
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:text>в присутствии:</xsl:text>
						<xsl:for-each select="iareqv:OfficialsPresent">
							<table class="inlinetable" style="width: 100%;">
							<tbody>
								<tr align="left">
									<td class="value" width="100%">
										<xsl:apply-templates select="." mode="PostFIO"/>
										<br/>
									</td>
								</tr>
								<tr align="center">
									<td class="descr" width="100%">
										<xsl:text>(должность, Ф.И.О.)</xsl:text>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:for-each>
					<xsl:text>Владельца товара или представителя владельца товара </xsl:text>
					<xsl:apply-templates select="iareqv:CargoOwnerRepresentative" mode="PostFIO"/>
					<xsl:text>, действующего на основании доверенности </xsl:text>
					<xsl:text> № </xsl:text>
					<span class="borderBottom" style="display: inline-block; min-width: 30mm;">
						<xsl:apply-templates select="iareqv:CargoOwnerRepresentative/iareqv:AttorneyNumber"/>
					</span>
					<xsl:text> от </xsl:text>
					<span class="borderBottom" style="display: inline-block; min-width: 30mm;">
						<xsl:apply-templates select="iareqv:CargoOwnerRepresentative/iareqv:AttorneyDate" mode="russian_date_month"/>
					</span>
					<br/>
					<xsl:text>в том, что в </xsl:text>
					<xsl:value-of select="substring(iareqv:InspectionDate, 12, 2)"/>
					<xsl:text> час. </xsl:text>
					<xsl:value-of select="substring(iareqv:InspectionDate, 15, 2)"/>
					<xsl:text> мин. </xsl:text>
					<xsl:apply-templates select="iareqv:InspectionDate" mode="russian_date_month"/>
					
					<br/>
					<br/>
					<xsl:text>Место проведения: </xsl:text>
					<xsl:apply-templates select="iareqv:InspectionPlace"/>
					
					<br/>
					<br/>
					<xsl:text>Проведен досмотр (осмотр) товара: </xsl:text>
					<xsl:if test="iareqv:UUID">
						<xsl:apply-templates select="iareqv:UUID"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:apply-templates select="iareqv:GoodsName"/>
					
					<br/>
					<br/>
					<xsl:text>товар прибыл по ветеринарным и товаротранспортным документам</xsl:text>
					<xsl:for-each select="*[local-name() = 'VeterinaryDoc' or local-name() = 'TransportDoc']">
						<xsl:if test="position() != 1"><xsl:text>, </xsl:text></xsl:if>
						<xsl:text> № </xsl:text>
						<xsl:apply-templates select="iareqv:DocNumber"/>
						<xsl:text> от </xsl:text>
						<xsl:apply-templates select="iareqv:DocDate" mode="russian_date_month"/>
					</xsl:for-each>
					<xsl:if test="iareqv:PackageQuantity">
						<xsl:text> в количестве </xsl:text>
						<xsl:apply-templates select="iareqv:PackageQuantity"/>
						<xsl:text> мест (голов)</xsl:text>
					</xsl:if>
					<xsl:text>, вес </xsl:text>
					<xsl:apply-templates select="iareqv:GrossWeightQuantity"/>
					<xsl:text> кг.</xsl:text>
					
					<br/>
					<br/>
					<xsl:text>Вид транспорта: </xsl:text>
					<xsl:apply-templates select="iareqv:TransportInfo"/>
					
					<br/>
					<br/>
					<xsl:text>Страна происхождения (отправления): </xsl:text>
					<xsl:apply-templates select="iareqv:OriginCountryCode"/>
					
					<br/>
					<xsl:text>Отправитель: </xsl:text>
					<xsl:apply-templates select="iareqv:ConsignorName"/>
					
					<br/>
					<br/>
					<xsl:text>Следующего в адрес</xsl:text>
					<table class="inlinetable" style="width: 100%;">
						<tbody>
							<tr align="left">
								<td class="value" width="100%">
									<xsl:apply-templates select="iareqv:Consignee"/>
									<br/>
								</td>
							</tr>
							<tr align="center">
								<td class="descr" width="100%">
									<xsl:text>(наименование, адрес хозяйствующего субъекта, предназначенного для хранения или переработки груза, карантинирования и т.д.)</xsl:text>
								</td>
							</tr>
						</tbody>
					</table>
					
					<br/>
					<br/>
					<xsl:text>Установлено следующее:</xsl:text>
					<br/>
					<xsl:apply-templates select="iareqv:ConformityGoodsType"/>
					<br/>
					<xsl:text>Иные сведения: </xsl:text>
					<table class="inlinetable" style="width: 100%;">
						<tbody>
							<tr align="left">
								<td class="value" width="100%">
									<xsl:apply-templates select="iareqv:Other"/>
									<br/>
								</td>
							</tr>
							<tr align="center">
								<td class="descr" width="100%">
									<xsl:text>(№ пломбы, отсутствие клинических признаков заболевания у животных, наличие трупов животных, посторонние вложения и т.д.)</xsl:text>
								</td>
							</tr>
						</tbody>
					</table>
					
					<br/>
					<br/>
					<xsl:text>Представитель подразделения уполномоченного органа:</xsl:text>
					<table class="inlinetable" style="width: 100%;">
						<tbody>
							<tr align="left">
								<td class="value" width="100%">
									<xsl:apply-templates select="iareqv:CustomsRepresentative" mode="PostFIO"/>
									<br/>
								</td>
							</tr>
							<tr align="center">
								<td class="descr" width="100%">
									<xsl:text>(должность, фамилия, имя, отчество)</xsl:text>
								</td>
							</tr>
						</tbody>
					</table>
					
					<br/>
					<br/>
					<xsl:text>Присутствующие должностные лица:</xsl:text>
					<xsl:for-each select="iareqv:OfficialsPresent">
						<table class="inlinetable" style="width: 100%;">
							<tbody>
								<tr align="left">
									<td class="value" width="100%">
										<xsl:apply-templates select="." mode="PostFIO"/>
										<br/>
									</td>
								</tr>
								<tr align="center">
									<td class="descr" width="100%">
										<xsl:text>(должность, фамилия, имя, отчество)</xsl:text>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:for-each>
					
					<br/>
					<br/>
					<xsl:text>Представитель хозяйствующего субъекта (владелец товара):</xsl:text>
					<table class="inlinetable" style="width: 100%;">
						<tbody>
							<tr align="left">
								<td class="value" width="100%">
									<xsl:apply-templates select="iareqv:CargoOwnerRepresentative" mode="PostFIO"/>
									<br/>
								</td>
							</tr>
							<tr align="center">
								<td class="descr" width="100%">
									<xsl:text>(должность, фамилия, имя, отчество)</xsl:text>
								</td>
							</tr>
						</tbody>
					</table>
					
					<br/>
					<br/>
					<div style="width: 100%; text-align: right;">Акт составляется в трех экземплярах</div>
					<br/>
					<br/>
					<xsl:text>МП/штамп</xsl:text>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="*" mode="address">
		<xsl:choose>
			<xsl:when test="*[local-name() = 'AddressText']">
				<xsl:apply-templates select="*[local-name() = 'AddressText']"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:for-each select="*[local-name() != 'AddressText' and local-name() != 'AddressKindCode']">
					<xsl:if test="position() != 1"><xsl:text>, </xsl:text></xsl:if>
					<xsl:apply-templates select="."/>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	<xsl:template match="*[local-name() = 'Customs']" mode="customs">
		<xsl:apply-templates select="*[local-name() = 'OfficeName']"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="*[local-name() = 'Code']"/>
	</xsl:template>
	
	<xsl:template match="*" mode="TransportMode">
		<xsl:choose>
			<xsl:when test=".=10">Морской траспорт </xsl:when>
			<xsl:when test=".=20">Железнодорожный транспорт </xsl:when>
			<xsl:when test=".=30">Автодорожный траспорт </xsl:when>
			<xsl:when test=".=40">Воздушный транспорт </xsl:when>
			<xsl:when test=".=50">Почтовое отправление</xsl:when>
			<xsl:when test=".=71">Трубопроводный траспорт</xsl:when>
			<xsl:when test=".=72">Линии электропередачи</xsl:when>
			<xsl:when test=".=80">Внутренний водный транспотр </xsl:when>
			<xsl:when test=".=90">Транспортное средство, перемещающееся в качестве товара своим ходом</xsl:when>
			<xsl:when test=".=99">Прочие </xsl:when>
		</xsl:choose>
	</xsl:template>
	
	<xsl:template match="*" mode="FIO">
		<xsl:for-each select="*[contains(local-name(), 'ame')]">
			<xsl:if test="position() != 1"><xsl:text> </xsl:text></xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="*" mode="PostFIO">
		<xsl:if test="*[local-name() = 'PersonPost']">
			<xsl:apply-templates select="*[local-name() = 'PersonPost']"/>
			<xsl:text>, </xsl:text>
		</xsl:if>
		<xsl:apply-templates select="." mode="FIO"/>
	</xsl:template>
	<!-- Шаблон для типа iareqv:AutoTransportType -->
	<xsl:template match="iareqv:AutoTransport">
			<xsl:text>, номер ТС: </xsl:text>
			<xsl:apply-templates select="iareqv:TransportIdentifier"/>

			<xsl:if test="iareqv:TrailerID">
				<xsl:text>, прицепы: </xsl:text>
				<xsl:for-each select="iareqv:TrailerID">
					<xsl:if test="position() != 1"><xsl:text>, </xsl:text></xsl:if>
					<xsl:value-of select="."/>
				</xsl:for-each>
			</xsl:if>

	</xsl:template>

	<!-- Шаблон для типа iareqv:ConformityGoods -->
	<xsl:template match="iareqv:ConformityGoodsType">

			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие товара товаросопроводительным документам</td>
					<td class="value graphMain" style="width:50%" align="center">
						<xsl:apply-templates select="iareqv:ConformityGoodsSign" mode="Sign"/>
					</td>
				</tr>
				<tr>
					<td></td>
					<td class="descr">(соответствует/не соответствует)</td>
				</tr>
			</table>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Температура внутри транспортного средства (контейнера)</td>
					<td class="value graphMain" style="width:50%" align="center">
						<xsl:apply-templates select="iareqv:TempInsideSign" mode="Sign"/>
					</td>
				</tr>
				<tr>
					<td></td>
					<td class="descr">(соответствует/не соответствует)</td>
				</tr>
			</table>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Температура товара (термометрия животных)</td>
					<td class="value graphMain" style="width:50%" align="center">
						<xsl:apply-templates select="iareqv:TempGoodsSign" mode="Sign"/>
					</td>
				</tr>
				<tr>
					<td></td>
					<td class="descr">(соответствует/не соответствует)</td>
				</tr>
			</table>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Органолептические оказатели</td>
					<td class="value graphMain" style="width:50%" align="center">
						<xsl:apply-templates select="iareqv:OrganolepticSign" mode="Sign"/>
					</td>
				</tr>
				<tr>
					<td></td>
					<td class="descr">(соответствует/не соответствует)</td>
				</tr>
			</table>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата выработки</td>
					<td class="value graphMain" style="width:50%" align="center">
						<xsl:apply-templates select="iareqv:ProductDateSign" mode="Sign"/>
					</td>
				</tr>
				<tr>
					<td></td>
					<td class="descr">(соответствует/не соответствует)</td>
				</tr>
			</table>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Срок реализации (хранения)</td>
					<td class="value graphMain" style="width:50%" align="center">
						<xsl:apply-templates select="iareqv:BestBeforeSign" mode="Sign"/>
					</td>
				</tr>
				<tr>
					<td></td>
					<td class="descr">(соответствует/не соответствует)</td>
				</tr>
			</table>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Упаковка</td>
					<td class="value graphMain" style="width:50%" align="center">
						<xsl:apply-templates select="iareqv:PackingSign" mode="Sign"/>
					</td>
				</tr>
				<tr>
					<td></td>
					<td class="descr">(соответствует/не соответствует)</td>
				</tr>
			</table>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Маркировка</td>
					<td class="value graphMain" style="width:50%" align="center">
						<xsl:apply-templates select="iareqv:MarkingSign" mode="Sign"/>
					</td>
				</tr>
				<tr>
					<td></td>
					<td class="descr">(соответствует/не соответствует)</td>
				</tr>
			</table>
			
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Ветеринарно-санитарное состояние транспортного средства (контейнера)</td>
					<td class="value graphMain" style="width:50%" align="center">
						<xsl:apply-templates select="iareqv:VetConditionTransportSign" mode="Sign"/>
					</td>
				</tr>
				<tr>
					<td></td>
					<td class="descr">(соответствует/не соответствует)</td>
				</tr>
			</table>
	</xsl:template>

	<xsl:template match="*" mode="Sign">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=".='1'">
					<xsl:text>Соответствует</xsl:text>
				</xsl:when>
				<xsl:when test=".='2'">
					<xsl:text>Не соответствует</xsl:text>
				</xsl:when>
				<xsl:when test=".='3'">
					<xsl:text>Не определено</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	
	<!-- Шаблон для типа iareqv:OrganizationType -->
	<xsl:template match="iareqv:Consignee">

			<xsl:apply-templates select="iareqv:OrganizationName"/>

			<xsl:if test="iareqv:INN">
				
				<xsl:text>, ИНН:</xsl:text>
				<xsl:apply-templates select="iareqv:INN"/>

			</xsl:if>
			
			<xsl:text>, адрес: </xsl:text>
			<xsl:apply-templates select="iareqv:Address"/>

	</xsl:template>
	
	<!-- Шаблон для типа iareqv:RWTransportType -->
	<xsl:template match="iareqv:RWTransport">
			<xsl:if test="iareqv:TrainNumber">
				<xsl:text>, номер поезда: </xsl:text>
				<xsl:apply-templates select="iareqv:TrainNumber"/>
			</xsl:if>
			<xsl:text>, вагоны: </xsl:text>
			<xsl:for-each select="iareqv:CarriageNumber">
				<xsl:if test="position() != 1"><xsl:text>, </xsl:text></xsl:if>
				<xsl:apply-templates select="."/>
			</xsl:for-each>
	</xsl:template>

	<!-- Шаблон для типа iareqv:TransportInfoType -->
	<xsl:template match="iareqv:TransportInfo">

		<xsl:apply-templates select="iareqv:TransportModeCode"/>
		<xsl:if test="iareqv:TransportIdentifier">
			<xsl:text>, номер: </xsl:text>
			<xsl:apply-templates select="iareqv:TransportIdentifier"/>
		</xsl:if>
		<xsl:if test="iareqv:RWTransport">
			<xsl:apply-templates select="iareqv:RWTransport"/>
		</xsl:if>
		<xsl:if test="iareqv:AutoTransport">
			<xsl:apply-templates select="iareqv:AutoTransport"/>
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
	<xsl:template name="russian_date_month">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:text>"</xsl:text>
				<xsl:value-of select="substring (., 9, 2)"/>
				<xsl:text>" </xsl:text>
				<xsl:variable name="month" select="substring(., 6, 2)"/>
				<xsl:choose>
					<xsl:when test="$month=1">января</xsl:when>
					<xsl:when test="$month=2">февраля</xsl:when>
					<xsl:when test="$month=3">марта</xsl:when>
					<xsl:when test="$month=4">апреля</xsl:when>
					<xsl:when test="$month=5">мая</xsl:when>
					<xsl:when test="$month=6">июня</xsl:when>
					<xsl:when test="$month=7">июля</xsl:when>
					<xsl:when test="$month=8">августа</xsl:when>
					<xsl:when test="$month=9">сентября</xsl:when>
					<xsl:when test="$month=10">октября</xsl:when>
					<xsl:when test="$month=11">ноября</xsl:when>
					<xsl:when test="$month=12">декабря</xsl:when>
				</xsl:choose>
				<xsl:text> </xsl:text>		
				<xsl:value-of select="substring(., 1, 4)"/> г.
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='InspectionActReqVeterin']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()"/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates/>
		</element>
	</xsl:template>
	<xsl:template name="get_xpath">
		<xsl:param name="node" select="."/>
		<xsl:variable name="xpath">
			<xsl:for-each select="$node/ancestor-or-self::*">
				<xsl:variable name="name">
					<xsl:value-of select="name()"/>
				</xsl:variable>
				<xsl:variable name="pos">
					<xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])"/>
				</xsl:variable>
				<xsl:choose>
					<xsl:when test="position()=last()">
						<xsl:value-of select="concat($name,'[',$pos,']')"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat($name,'[',$pos,']','/')"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:value-of select="$xpath"/>
	</xsl:template>
	<xsl:template match="*" mode="date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date_month">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_month">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="translate(.,'.', ',')"/>
		</element>
	</xsl:template>
</xsl:stylesheet>
