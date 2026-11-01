<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:crreqv="urn:customs.ru:Information:SQDocuments:ConfirmReceiveReqVeterin:5.26.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
	<!-- Шаблон для типа ConfirmReceiveReqVeterinType -->
	<xsl:variable name="w" select="210"/>
	<xsl:template match="crreqv:ConfirmReceiveReqVeterin">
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
				<xsl:apply-templates select="crreqv:ActCargoReturn"/>
				<xsl:apply-templates select="crreqv:DeclarationReturn"/>
				<xsl:apply-templates select="crreqv:ViolationAct"/>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="crreqv:ActCargoReturn">
		<div class="page" style="width: {$w}mm;">
			<table>
				<tbody>
					<tr align="center">
						<td>
							Административная единица Евразийского экономического союза
						</td>
					</tr>
					<tr align="center">
						<td class="borderBottom">
							
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td>
							Уполномоченный орган, оформивший акт
						</td>
					</tr>
					<tr align="center">
						<td class="borderBottom">
							<xsl:apply-templates select="crreqv:AuthorizedOrganization/crreqv:Customs" mode="customs"/>
							<br/>
						</td>
					</tr>
					<tr>
						<td>
							<xsl:apply-templates select="crreqv:Act/crreqv:DocDate" mode="russian_date_month"/>
						</td>
					</tr>
					<tr>
						<td>
							<xsl:text>Адрес </xsl:text>
							<xsl:apply-templates select="crreqv:AuthorizedOrganization/crreqv:Address" mode="address"/>
						</td>
					</tr>
					<tr>
						<td>
							<xsl:text>Телефон </xsl:text>
							<xsl:apply-templates select="crreqv:AuthorizedOrganization/crreqv:Phone"/>
						</td>
					</tr>
					<tr>
						<td>
							<xsl:text>E-mail </xsl:text>
							<xsl:apply-templates select="crreqv:AuthorizedOrganization/crreqv:E_Mail"/>
						</td>
					</tr>
				</tbody>
			</table>
			<table>
				<tbody>
					<tr>
						<td align="center" class="title">
							<font size="4">
								<b>
									<xsl:text>АКТ</xsl:text>
									<xsl:text> № </xsl:text>
									<xsl:apply-templates select="crreqv:Act/crreqv:DocNumber"/>
									<br/>
									<xsl:text>О ВОЗВРАТЕ ГРУЗА</xsl:text>
								</b>
							</font>
						</td>
					</tr>
				</tbody>
			</table>
			
			<br/>
			<br/>
			<xsl:text>Мною, ветеринарным инспектором</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:CustomsPerson" mode="PostFIO"/>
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
			
			<br/>
			<xsl:text>в присутствии представителя грузополучателя, др. лиц</xsl:text>
			<xsl:for-each select="*[local-name() = 'OwnerRepresentative' or local-name() = 'OfficialsPresent']">
				<table class="inlinetable" style="width: 100%;">
					<tbody>
						<tr align="left">
							<td class="value" width="100%">
								<xsl:apply-templates select="." mode="FIOPost"/>
								<br/>
							</td>
						</tr>
						<tr align="center">
							<td class="descr" width="100%">
								<xsl:text>(фамилия, имя, отчество, должность, наименование организации)</xsl:text>
							</td>
						</tr>
					</tbody>
				</table>
			</xsl:for-each>
			
			<br/>
			<xsl:text>Принято решение о возврате</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:GoodsName"/>
							<xsl:text>, кол-во мест </xsl:text>
							<xsl:apply-templates select="crreqv:PackageQuantity"/>
							<xsl:text>, вес </xsl:text>
							<xsl:apply-templates select="crreqv:GrossWeightQuantity"/>
							<xsl:text> кг</xsl:text>
							<xsl:if test="crreqv:NetWeightQuantity">
								<xsl:text>, нетто </xsl:text>
								<xsl:apply-templates select="crreqv:NetWeightQuantity"/>
								<xsl:text> кг</xsl:text>
							</xsl:if>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>(наименование товара, количество мест, вес)</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>Поступившего из</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:CountryDispatchCode"/>
							<br/>
							<xsl:apply-templates select="crreqv:Consignee"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>(наименование страны, региона Евразийского экономического сюза)</xsl:text>
							<br/>
							<xsl:text>(название и адрес получателя, телефон)</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			
			<br/>
			<xsl:text>Вид транспорта</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:TransportInfo"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>(№ транспортного средства и название)</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			
			<br/>
			<xsl:text>По сопроводительным документам</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:VetCertificate" mode="spaced"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>(ветеринарный сертификат, удостоверение качества и безопасности)</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			
			<br/>
			<xsl:text>Разрешение на ввоз/вывоз, номер и дата</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:VetPermit" mode="spaced"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>(при необходимости)</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			
			<br/>
			<br/>
			<xsl:text>Отправитель: </xsl:text>
			<xsl:apply-templates select="crreqv:ConsignorName"/>
			<br/>
			<xsl:text>Получатель: </xsl:text>
			<xsl:apply-templates select="crreqv:Consignee/crreqv:OrganizationName"/>
			
			<br/>
			<br/>
			<xsl:text>Причины возврата:</xsl:text>
			<br/>
			<xsl:apply-templates select="crreqv:ReturnReason"/>
			
			<br/>
			<br/>
			<xsl:text>МП</xsl:text>
			
			<br/>
			<br/>
			<br/>
			<br/>
			<xsl:text>Подписи:</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:CustomsPerson" mode="FIO"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:OwnerRepresentative" mode="FIO"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<xsl:for-each select="crreqv:OfficialsPresent">
				<table class="inlinetable" style="width: 100%;">
					<tbody>
						<tr align="left">
							<td class="value" width="100%">
								<xsl:apply-templates select="." mode="FIO"/>
								<br/>
							</td>
						</tr>
					</tbody>
				</table>
			</xsl:for-each>
			
			<br/>
			<br/>
			<xsl:text>Акт составлен в </xsl:text>
			<span class="borderBottom" style="display: inline-block;width: 10mm;"></span>
			<xsl:text> экземплярах.</xsl:text>
			
			<xsl:call-template name="receiver">
				<xsl:with-param name="num" select="'1'"/>
				<xsl:with-param name="actNum" select="crreqv:Act/crreqv:DocNumber"/>
				<xsl:with-param name="who" select="crreqv:CustomsRepresentative"/>
			</xsl:call-template>
			<xsl:call-template name="receiver">
				<xsl:with-param name="num" select="'2'"/>
				<xsl:with-param name="actNum" select="crreqv:Act/crreqv:DocNumber"/>
			</xsl:call-template>
			<xsl:call-template name="receiver">
				<xsl:with-param name="num" select="'3'"/>
				<xsl:with-param name="actNum" select="crreqv:Act/crreqv:DocNumber"/>
			</xsl:call-template>
		</div>
	</xsl:template>
	
	<xsl:template match="crreqv:DeclarationReturn">
		<div class="page" style="width: {$w}mm;">
			<table>
				<tbody>
					<tr>
						<td align="center" class="title">
							<font size="4">
								<b>
									<xsl:text>Декларация</xsl:text>
									<br/>
									<xsl:text>о возврате груза / Non-manipulation</xsl:text>
									<br/>
									<xsl:text>declaration</xsl:text>
								</b>
							</font>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<br/>
			<xsl:text>A. Описание груза/Consignment details</xsl:text>
			<br/>
			<br/>
			<xsl:text>1. Вид товара/Consignment type</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:GoodsName"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>2. Страна происхождения/Country of origin</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:OriginCountryCode"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>3. Транспортное средство/Means of transport</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:TransportInfo"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>(№ вагона, автомашины, контейнера, рейс самолета, название судна/</xsl:text>
							<br/>
							<xsl:text>the number of railway carriage, truck, container, flight-number, name of the ship)</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>4. № пломбы/Seal No</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:ArrivalSealNumber"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>5. Количество мест/Quantity of goods </xsl:text>
			<span class="value borderBottom" style="display: inline-block;width: 15mm;">
				<xsl:apply-templates select="crreqv:PackageQuantity"/>
			</span>
			<xsl:text> Вес/Weight </xsl:text>
			<span class="value borderBottom" style="display: inline-block;width: 15mm;">
				<xsl:apply-templates select="crreqv:GrossWeightQuantity"/>
			</span>
			<br/>
			<xsl:text>6. Маркировка/Labelling</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:Marking"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>7. № ветеринарного сертификата/Veterinary Certificate No</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:VetCertificate/crreqv:DocNumber"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>Дата выдачи/date of issue </xsl:text>
			<span class="value borderBottom" style="display: inline-block; width: 30mm;">
				<xsl:apply-templates select="crreqv:VetCertificate/crreqv:DocDate" mode="russian_date"/>
			</span>
			<br/>
			<xsl:text>8. Сертификат выдан компетентным органом/Issued by Competent authority</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:VetCertificate/crreqv:IssueCountryCode"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>9. Последняя страна ЕС, из которой отправлен груз/Member state in the UE from which consignment las dispatched</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:CountryDispatchCode"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>10. Соответствие груза представленным документам/Consignment corresponds to documents presented</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:ConformityCargoSign" mode="yesno"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>(да/нет) (yes/no)</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>11. Соответствие транспортного средства и режима транспортировки/Means of transport and regime of transportation meets the relevant requirements</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:TransportationSign" mode="yesno"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>(да/нет) (yes/no)</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			
			<br/>
			<br/>
			<br/>
			<xsl:text>B. Заявление/Statement</xsl:text>
			
			<br/>
			<br/>
			<xsl:text>Товар, упомянутый выше не разрешен к приемке в/The consignment mentioned above has been refused acceptance in</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:CountryDestinationCode"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>по причине невыполнения следующих ветеринарных требований Евразийского экономического союза пр импорте/because it does not meet the following Eurasian economic union veterinary import requirements:</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:ReturnReason"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:text>Я, государственный ветеринарный врач, подтверждаю, что возвращаемый товар, поступивший на таможенную территорию Евразийского экономического союза под пломбой №/The state veterinary inspector, confirm that the returned consognment which entered the customs territory of the Customs union with the seal No</xsl:text>
			<table class="inlinetable" style="width: 99%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:DepartureSealNumber"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<xsl:text>,</xsl:text>
			<br/>
			<xsl:text>не подвергался каким-либо манипуляциям, изменившим его состояние, включая транспортировку и хранение/has ot undergone any handling altering its status including transport and storage.</xsl:text>
			<br/>
			<br/>
			<xsl:text>Транспортное средство, в котором возвращается груз, пломибровано пломбой/The means of transport which contains the returned consigmnent is resealed with the seal No </xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:DepartureSealNumber"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			
			<br/>
			<br/>
			<br/>
			<xsl:text>Статус лица, подтверждающего декларацию/Status of person confirming the declaration</xsl:text>
			<br/>
			<br/>
			<xsl:text>ФИО печатными буквами/Name in capital letters</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%" style="text-transform: uppercase">
							<xsl:apply-templates select="crreqv:CustomsPerson" mode="FIO"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>Подпись/Signature</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			<xsl:text>Должность/Position</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:CustomsPerson/crreqv:PersonPost"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<xsl:text>Компетентный орган/Competent authority</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:CustomsCode"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
			<xsl:text>Дата/Date</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:DeclarationDate" mode="russian_date"/>
							<br/>
						</td>
					</tr>
				</tbody>
			</table>
		</div>
	</xsl:template>
	
	<xsl:template match="crreqv:ViolationAct">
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
							<xsl:apply-templates select="crreqv:AuthorizedOrganization/crreqv:Customs" mode="customs"/>
							<br/>
						</td>
					</tr>
					<tr>
						<td align="right">
							<xsl:apply-templates select="crreqv:Act/crreqv:DocDate" mode="russian_date_month"/>
						</td>
					</tr>
					<tr>
						<td>
							<xsl:text>Адрес </xsl:text>
							<xsl:apply-templates select="crreqv:AuthorizedOrganization/crreqv:Address" mode="address"/>
						</td>
					</tr>
					<tr>
						<td>
							<xsl:text>Телефон </xsl:text>
							<xsl:apply-templates select="crreqv:AuthorizedOrganization/crreqv:Phone"/>
						</td>
					</tr>
					<tr>
						<td>
							<xsl:text>E-mail </xsl:text>
							<xsl:apply-templates select="crreqv:AuthorizedOrganization/crreqv:E_Mail"/>
						</td>
					</tr>
				</tbody>
			</table>
			<table>
				<tbody>
					<tr>
						<td align="center" class="title">
							<font size="4">
								<b>
									<xsl:text>АКТ</xsl:text>
									<xsl:text> № </xsl:text>
									<xsl:apply-templates select="crreqv:Act/crreqv:DocNumber"/>
									<br/>
									<xsl:text>о нарушении Единых ветеринарно-санитарных требований</xsl:text>
									<br/>
									<xsl:text>при перевозках товаров, подконтрольных</xsl:text>
									<br/>
									<xsl:text>государственном ветеринарному надзору</xsl:text>
								</b>
							</font>
						</td>
					</tr>
				</tbody>
			</table>
			
			<br/>
			<br/>
			<xsl:text>Настоящий акт составлен</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:CustomsPerson" mode="PostFIO"/>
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
			
			<br/>
			<xsl:text>в присутствии:</xsl:text>
			<xsl:for-each select="crreqv:OfficialsPresent">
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
			<xsl:text>представителя грузополучателя (экспедитора)</xsl:text>
			<xsl:apply-templates select="crreqv:CargoOwnerRepresentative" mode="PostFIO"/>
			<xsl:text>, действующего на основании доверенности </xsl:text>
			<xsl:text> № </xsl:text>
			<span class="borderBottom" style="display: inline-block; min-width: 30mm;">
				<xsl:apply-templates select="crreqv:CargoOwnerRepresentative/crreqv:AttorneyNumber"/>
			</span>
			<xsl:text> от </xsl:text>
			<span class="borderBottom" style="display: inline-block; min-width: 30mm;">
				<xsl:apply-templates select="crreqv:CargoOwnerRepresentative/crreqv:AttorneyDate" mode="russian_date_month"/>
			</span>
			<br/>
			<xsl:text>в том, что в </xsl:text>
			<xsl:value-of select="substring(crreqv:GoodsArrivalDate, 12, 2)"/>
			<xsl:text> час. </xsl:text>
			<xsl:value-of select="substring(crreqv:GoodsArrivalDate, 15, 2)"/>
			<xsl:text> мин. </xsl:text>
			<xsl:apply-templates select="crreqv:GoodsArrivalDate" mode="russian_date_month"/>
			<br/>
			<xsl:text>по товарнотранспортному документу </xsl:text>
			<xsl:for-each select="*[local-name() = 'TransportDoc']">
				<xsl:text> № </xsl:text>
				<xsl:apply-templates select="crreqv:DocNumber"/>
				<xsl:text> от </xsl:text>
				<xsl:apply-templates select="crreqv:DocDate" mode="russian_date_month"/>
			</xsl:for-each>
			<br/>
			<xsl:text>прибыл товар</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:GoodsName"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>наименование груза</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			<xsl:if test="crreqv:PackageQuantity">
				<xsl:text> в количестве </xsl:text>
				<xsl:apply-templates select="crreqv:PackageQuantity"/>
				<xsl:text> мест (голов)</xsl:text>
			</xsl:if>
			<xsl:text>, вес </xsl:text>
			<xsl:apply-templates select="crreqv:GrossWeightQuantity"/>
			<xsl:text> кг.</xsl:text>
			<br/>
			<br/>
			<xsl:text>Ветеринарный сопроводительный документ </xsl:text>
			<xsl:for-each select="*[local-name() = 'VetCertificate']">
				<xsl:text> № </xsl:text>
				<xsl:apply-templates select="crreqv:DocNumber"/>
				<xsl:text> от </xsl:text>
				<xsl:apply-templates select="crreqv:DocDate" mode="russian_date_month"/>
			</xsl:for-each>
			<br/>
			<xsl:text>выдано</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:VetCertificate/crreqv:IssueCountryCode"/>
							<br/>
						</td>
					</tr>
					<tr align="center">
						<td class="descr" width="100%">
							<xsl:text>(страна-экспортер, организация, должность, Ф.И.О.)</xsl:text>
						</td>
					</tr>
				</tbody>
			</table>
			<br/>
			<br/>
			<xsl:text>Местро (страна) отправления: </xsl:text>
			<xsl:apply-templates select="crreqv:CountryDispatchCode"/>
			
			<br/>
			<xsl:text>Отправитель: </xsl:text>
			<xsl:apply-templates select="crreqv:Consignor"/>
			
			<br/>
			<br/>
			<xsl:text>Следующего в адрес</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:Consignee"/>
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
			<xsl:text>Установлено</xsl:text>
			<br/>
			<xsl:apply-templates select="crreqv:ViolationsList"/>
			
			<br/>
			<br/>
			<xsl:text>На основании актов, входящих в право Евразийского экономического союза в области ветеринарии принятое решение: </xsl:text>
			<xsl:apply-templates select="crreqv:InspectorDecision"/>
			
			<br/>
			<br/>
			<xsl:text>Представитель подразделения уполномоченного органа:</xsl:text>
			<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:apply-templates select="crreqv:CustomsPerson" mode="PostFIO"/>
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
			<xsl:for-each select="crreqv:OfficialsPresent">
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
							<xsl:apply-templates select="crreqv:CargoOwnerRepresentative" mode="PostFIO"/>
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
			<div style="width: 100%; text-align: center;">Акт составляется в трех экземплярах</div>
			<br/>
			<br/>
			<div style="width: 100%">
				Подписывается ветврачом и лицами (не менее двух), участвующими в удостоверении обстоятельств, послуживших основанием для составления акта.
			</div>
			<br/>
			<xsl:text>МП</xsl:text>
		</div>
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
	
	<xsl:template match="crreqv:InspectorDecision">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 1">Недостаточно сведений</xsl:when>
				<xsl:when test=". = 2">Предъявить ветнадзору / подлежит ветнадзору (результат документарного контроля)</xsl:when>
				<xsl:when test=". = 3">Провести досмотр таможенным органом в пункте пропуска (результат документарного контроля)</xsl:when>
				<xsl:when test=". = 4">Ввоз разрешен (окончательное решение)</xsl:when>
				<xsl:when test=". = 5">Ввоз запрещен (окончательное решение)</xsl:when>
				<xsl:when test=". = 6">Ввоз разрешен. Подлежит досмотру в месте назаначения (доставки) (окончательное решение)</xsl:when>
				<xsl:when test=". = 7">Ввоз разрешен. Подлежит досмотру в специально оборудованных и оснащенных местах (окончательное решение)</xsl:when>
				<xsl:when test=". = 8">Ввоз разрешен. Предъявить ветнадзору (окончательное решение)</xsl:when>
				<xsl:when test=". = 9">Ввоз разрешен/Выпуск разрешен (Решение после контроля в СВХ)</xsl:when>
				<xsl:when test=". = 10">Выпуск разрешен (Решение после контроля в СВХ)</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	
	<xsl:template match="*" mode="yesno">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 0 or translate(substring(., 1, 1), 'f', 'F') = 'F'">нет</xsl:when>
				<xsl:otherwise>да</xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	
	<xsl:template name="receiver">
		<xsl:param name="num"/>
		<xsl:param name="actNum"/>
		<xsl:param name="who"/>
		<br/>
		<br/>
		<xsl:value-of select="$num"/>
		<xsl:text> экз. Акта о возврате груза № </xsl:text>
		<xsl:value-of select="$actNum"/>
		<xsl:text> получил</xsl:text>
		<table class="inlinetable" style="width: 100%;">
				<tbody>
					<tr align="left">
						<td class="value" width="100%">
							<xsl:if test="$who">
								<xsl:apply-templates select="$who" mode="PostFIO"/>
							</xsl:if>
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
	</xsl:template>
	
	<xsl:template match="*" mode="spaced">
		<xsl:for-each select="*">
			<xsl:if test="position() != 1"><xsl:text> </xsl:text></xsl:if>
			<xsl:choose>
				<xsl:when test="contains(local-name(), 'Date')">
					<xsl:apply-templates select="." mode="russian_date"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	
	<xsl:template match="crreqv:AutoTransport">
			<xsl:text>, номер ТС: </xsl:text>
			<xsl:apply-templates select="crreqv:TransportIdentifier"/>

			<xsl:if test="crreqv:TrailerID">
				<xsl:text>, прицепы: </xsl:text>
				<xsl:for-each select="crreqv:TrailerID">
					<xsl:if test="position() != 1"><xsl:text>, </xsl:text></xsl:if>
					<xsl:value-of select="."/>
				</xsl:for-each>
			</xsl:if>

	</xsl:template>
	<xsl:template match="crreqv:RWTransport">
			<xsl:if test="crreqv:TrainNumber">
				<xsl:text>, номер поезда: </xsl:text>
				<xsl:apply-templates select="crreqv:TrainNumber"/>
			</xsl:if>
			<xsl:text>, вагоны: </xsl:text>
			<xsl:for-each select="crreqv:CarriageNumber">
				<xsl:if test="position() != 1"><xsl:text>, </xsl:text></xsl:if>
				<xsl:apply-templates select="."/>
			</xsl:for-each>
	</xsl:template>
	<xsl:template match="crreqv:TransportInfo">

		<xsl:apply-templates select="crreqv:TransportModeCode"/>
		<xsl:if test="crreqv:TransportIdentifier">
			<xsl:text>, номер: </xsl:text>
			<xsl:apply-templates select="crreqv:TransportIdentifier"/>
		</xsl:if>
		<xsl:if test="crreqv:RWTransport">
			<xsl:apply-templates select="crreqv:RWTransport"/>
		</xsl:if>
		<xsl:if test="crreqv:AutoTransport">
			<xsl:apply-templates select="crreqv:AutoTransport"/>
		</xsl:if>
			
	</xsl:template>
	
	<xsl:template match="crreqv:Consignee|crreqv:Consignor">

			<xsl:apply-templates select="crreqv:OrganizationName"/>

			<xsl:if test="crreqv:INN">
				
				<xsl:text>, ИНН:</xsl:text>
				<xsl:apply-templates select="crreqv:INN"/>

			</xsl:if>
			
			<xsl:text>, адрес: </xsl:text>
			<xsl:apply-templates select="crreqv:Address"/>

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
	<xsl:template match="*" mode="FIOPost">
		<xsl:apply-templates select="." mode="FIO"/>
		<xsl:if test="*[local-name() = 'PersonPost']">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="*[local-name() = 'PersonPost']"/>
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
	<xsl:template match="//*[local-name()='ConfirmReceiveReqVeterin']//*" priority="-1">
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
