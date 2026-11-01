<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:ri_nlg="urn:customs.ru:Information:SQDocuments:RosImNotifLocationGoods:5.24.0">
	<!-- Шаблон для типа RosImNotifLocationGoodsType -->
	<xsl:template match="ri_nlg:RosImNotifLocationGoods">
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
										<b>Уведомление Росимущества о наличии и месте нахождения Имущества</b>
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
							<td class="annot graphMain" style="width:50%">Номер уведомления о наличии Имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:NotifNumber"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата уведомления о наличии Имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_nlg:NotifDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Сведения о категории Имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:CategoriesInfo"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование таможенного органа, направившего уведомление</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:CustomsOfficeFullName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Адрес таможенного органа, направившего уведомление</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:CustomsAddress"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование Территориального органа Росимущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:TerrOrgRosImName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Тип документа-основания</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:BasisDocKind"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">№  документа об обращении в федеральную собственность</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:AppealFedPropNumber"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата документа об обращении в федеральную собственность</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_nlg:AppealFedPropDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование органа, принявшего решение об обращении товара в федеральную собственность</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:OrgDecisionAppFedPropName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Правовой статус Имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:LegalStatusGoods"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Лицо, у которого изъято Имущество</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:PersonGoods"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Статья, по которой Имущество обращено в федеральную собственность </td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:ArticleGoodsToFedProp"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование организации, осуществляющей хранение имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:OrgStorageGoods"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Фактический адрес хранения имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:AddressStorageGoods"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ri_nlg:PersonSignNotif">
						<div class="title marg-top">Лицо, подписавшее уведомление</div>
						<div>
							<xsl:apply-templates select="ri_nlg:PersonSignNotif">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер телефона исполнителя</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:ExecutorPhone"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ri_nlg:Executor">
						<div class="title marg-top">ФИО исполнителя</div>
						<div>
							<xsl:apply-templates select="ri_nlg:Executor">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер дела учета</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:NumberCaseAcc"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Полное наименование вида или группы однородных товаров с указанием их идентификационных и иных отличительных признаков (полное соответствие документу-основанию по описанию и количеству позиций. Запрещено объединение или разъединение позиций товара)</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="ri_nlg:GoodsInfo">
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
							<td class="annot graphMain" style="width:50%">Идентификационный номер позиции имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:GoodsID"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Количество Имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:CountGoods"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование единицы измерения (шт., кг, литры и т.п.)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:MeasureUnitCountName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Категория Имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nlg:CategGoods"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Объем Имущества (в куб. м., для жидкостей литры)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="translate(ri_nlg:VolumeGoods, '.', ',')"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код ТН ВЭД</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="ri_nlg:TNVED">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<xsl:if test="ri_nlg:OKPD2">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код ОКПД 2 </td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="ri_nlg:OKPD2">
										<xsl:value-of select="."/>
										<xsl:if test="position()!=last()">
											<xsl:text>, </xsl:text>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ri_nlg:AmountUnitGoods">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Стоимость единицы Имущества товара (руб.)</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="translate(ri_nlg:AmountUnitGoods, '.', ',')"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ri_nlg:AmountKindGoods">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Общая стоимость вида Имущества по забалансовому учету (руб.)</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="translate(ri_nlg:AmountKindGoods, '.', ',')"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Общая стоимость товарной партии Имущества по забалансовому учету (руб.)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="translate(ri_nlg:AmountPartGoods, '.', ',')"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дополнительные сведения об Имуществе</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="ri_nlg:AddGoodsInfo">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<div class="title marg-top">Электронный образ (копии) сканированных  документов, прикрепленных к делам учета имущества: документ-основание (решения суда, ГТД и иные), экспертные заключения и иные документы</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Ссылка на приложенные материалы (например, к запросу могут быть приложены фотографии физического лица)</td>
								<td class="graphMain bordered">Описание приложенных материалов</td>
							</tr>
							<xsl:for-each select="ri_nlg:AttachmentInfo">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа ri_nlg:AttachmentInfoType -->
	<xsl:template match="ri_nlg:AttachmentInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ri_nlg:AttachmentLink"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ri_nlg:AttachmentDescr"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="ri_nlg:Executor">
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
	<xsl:template match="ri_nlg:PersonSignNotif">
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
