<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:ri_otgr="urn:customs.ru:Information:SQDocuments:RosImOrderTransferGoodsTObyRevoc:5.24.0">
	<!-- Шаблон для типа RosImOrderTransferGoodsTObyRevocType -->
	<xsl:template match="ri_otgr:RosImOrderTransferGoodsTObyRevoc">
		<xsl:param name="w" select="190"/>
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
										<b>Поручение (заявка) на передачу Имущества/Товаров таможенному органу  (в случае отзыва)</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!--table>
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование таможенного органа, передавшего Имущество / Товары</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_otgr:CustomsOfficeFullName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер уведомления о наличии и месте нахождения Имущества </td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_otgr:NotifNumber"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата уведомления о наличии и месте нахождения Имущества </td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_otgr:NotifDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата уведомления о предстоящей передаче невостребованных Товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_otgr:NotifFutureTransfDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер уведомления о предстоящей передаче невостребованных Товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_otgr:NotifFutureTransfNumber"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Полное наименование вида или группы однородных товаров с указанием их идентификационных и иных отличительных признаков</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="ri_otgr:GoodsInfo">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификационный номер позиции Имущества / Товара</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_otgr:GoodsID"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Количество товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="translate(ri_otgr:CountGoods, '.', ',')"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование единицы измерения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_otgr:MeasureUnitCountName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата регистрации уведомления в АС "ПИБИ"</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_otgr:NotifPIBIRegDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Регистрационный номер ПИБИ</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_otgr:NotifPIBIRegNumber"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер поручения (заявки) на передачу Имущества / Товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_otgr:OrderTransfNumber"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата поручения (заявки) на передачу Имущества / Товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_otgr:OrderTransfDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование  территориального органа Росимущества, оформившего поручение (заявку) на передачу Имущества / Товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_otgr:TerrOrgRosImName"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ri_otgr:ContractInfo">
						<div class="title marg-top">Реквизиты государственного контракта на оказание услуг по приему и хранению конфискованного, движимого бесхозяйного и иного имущества, обращенного в собственность государства либо изъятого имущества</div>
						<div>
							<xsl:apply-templates select="ri_otgr:ContractInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ri_otgr:WarrantInfo">
						<div class="title marg-top">Реквизиты доверенности Росимущества</div>
						<div>
							<xsl:apply-templates select="ri_otgr:WarrantInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ri_otgr:AttachmentInfo">
						<div class="title marg-top">Электронный образ (сканированная копия) поручения (заявки) Росимущества на передачу имущества</div>
						<div>
							<xsl:apply-templates select="ri_otgr:AttachmentInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ri_otgr:PersonSignNotif">
						<div class="title marg-top">Лицо, подписавшее документ</div>
						<div>
							<xsl:apply-templates select="ri_otgr:PersonSignNotif">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер телефона исполнителя</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_otgr:ExecutorPhone"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ri_otgr:Executor">
						<div class="title marg-top">ФИО исполнителя</div>
						<div>
							<xsl:apply-templates select="ri_otgr:Executor">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа ri_otgr:AttachmentInfoType -->
	<xsl:template match="ri_otgr:AttachmentInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Ссылка на приложенный электронный образ (сканированную копию) </td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_otgr:AttachmentLink"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Содержание</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_otgr:AttachmentDescr"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ri_otgr:ContractInfoType -->
	<xsl:template match="ri_otgr:ContractInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ri_otgr:ContractDesc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения о контракте</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ri_otgr:ContractDesc">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер контракта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_otgr:ContractNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата контракта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="ri_otgr:ContractDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="ri_otgr:Executor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="ri_otgr:PersonSignNotif">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ri_otgr:WarrantExecutorType -->
	<xsl:template match="ri_otgr:WarrantExecutor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование поверенной организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_otgr:NameAgentOrg"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Ф.И.О. доверенного лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_otgr:FIOAgent"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ri_otgr:WarrantInfoType -->
	<xsl:template match="ri_otgr:WarrantInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата доверенности</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="ri_otgr:WarrantDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер доверенности</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_otgr:WarrantNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="ri_otgr:WarrantExecutor">
				<div class="title marg-top">Уполномоченное лицо (исполнитель)</div>
				<div>
					<xsl:apply-templates select="ri_otgr:WarrantExecutor">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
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
</xsl:stylesheet>
