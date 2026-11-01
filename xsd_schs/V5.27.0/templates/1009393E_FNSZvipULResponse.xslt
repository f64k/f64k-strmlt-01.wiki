<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:tns="urn:customs.ru:Information:SQDocuments:FNSZvipULResponse:5.24.0">
	<!-- Шаблон для типа FNSZvipULResponseType -->
	<xsl:template match="tns:FNSZvipULResponse">
	<xsl:param name="w" select="277" />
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
					padding: 10mm 10mm 10mm 10mm;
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
										<b>Выписка из ЕГРЮЛ в отношении юридического лица</b>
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
							<td class="annot graphMain" style="width:50%">Идентификатор запроса. Указывается GUID запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="tns:IdDok" />
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код обработки запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="tns:KodObrab" />
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<div class="title marg-top">Сведения о юридическом лице</div>
							<div>
								<xsl:apply-templates select="tns:SvYUL"/>
							</div>
						</tr>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>

  <!-- Шаблон для типа tns:SvYUL -->
	<xsl:template match="tns:SvYUL">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width: {$w}mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата формирования сведений из ЕГРЮЛ в отношении юридического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:DataVyp" mode="russian_date" />
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата присвоения ОГРН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:DataOGRN" mode="russian_date" />
					</td>
				</tr>
			</table>
			<xsl:if test="tns:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:INN" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tns:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП юридического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:KPP" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tns:KodOPF">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код по выбранному классификатору/ Является обязательным при наличии реквизита СпрОПФ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:KodOPF" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:OGRN" />
					</td>
				</tr>
			</table>
			<xsl:if test="tns:SprOPF">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование классификатора, по которому введены сведения об организационно-правовой форме: ОКОПФ, КОПФ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:SprOPF" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tns:PolnNaimOPF">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Полное наименование организационно-правовой формы. Передается в случае, если сведения об ОПФ были внесены без учета классификатора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:PolnNaimOPF" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tns:SvNaimYUL">
				<div class="title marg-top">Сведения о наименовании юридического лица</div>
				<div>
					<xsl:apply-templates select="tns:SvNaimYUL">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvAdresYUL">
				<div class="title marg-top">Сведения об адресе (месте нахождения)</div>
				<div>
					<xsl:apply-templates select="tns:SvAdresYUL">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvAdrElPochty">
				<div class="title marg-top">Сведения об адресе электронной почты юридического лица</div>
				<div>
					<xsl:apply-templates select="tns:SvAdrElPochty">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvObrYUL">
				<div class="title marg-top">Сведения о регистрации (образовании) юридического лица</div>
				<div>
					<xsl:apply-templates select="tns:SvObrYUL">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvRegOrg">
				<div class="title marg-top">Сведения о регистрирующем органе по месту нахождения юридического лица</div>
				<div>
					<xsl:apply-templates select="tns:SvRegOrg" mode="SvRegOrgType">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvStatus">
				<div class="title marg-top">Сведения о состоянии (статусе) юридического лица</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код статуса юридического лица по справочнику СЮЛСТ</td>
							<td class="graphMain bordered">Наименование статуса юридического лица по справочнику СЮЛСТ</td>
							<td class="graphMain bordered">Сведения о решении о предстоящем исключении недействующего ЮЛ из ЕГРЮЛ и его публикации </td>
							<td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи</td>
							<td class="graphMain bordered">ГРН и дата внесения исправления </td>
						</tr>
						<xsl:for-each select="tns:SvStatus">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="tns:SvPrekrUL">
				<div class="title marg-top">Сведения о прекращении юридического лица</div>
				<div>
					<xsl:apply-templates select="tns:SvPrekrUL">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvUchetNO">
				<div class="title marg-top">Сведения об учете в налоговом органе</div>
				<div>
					<xsl:apply-templates select="tns:SvUchetNO">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvRegPF">
				<div class="title marg-top">Сведения о регистрации юридического лица в качестве страхователя в территориальном органе Пенсионного фонда Российской Федерации</div>
				<div>
					<xsl:apply-templates select="tns:SvRegPF">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvRegFSS">
				<div class="title marg-top">Сведения о регистрации юридического лица в качестве страхователя в исполнительном органе Фонда социального страхования Российской Федерации</div>
				<div>
					<xsl:apply-templates select="tns:SvRegFSS">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvUstKap">
				<div class="title marg-top">Сведения о размере указанного в учредительных документах коммерческой организации уставного капитала (складочного капитала, уставного фонда, паевого фонда)</div>
				<div>
					<xsl:apply-templates select="tns:SvUstKap">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvTipUstav">
				<div class="title marg-top">Сведения об использовании юридическим лицом типового устава</div>
				<div>
					<xsl:apply-templates select="tns:SvTipUstav">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvUprOrg">
				<div class="title marg-top">Сведения об управляющей организации</div>

				<xsl:apply-templates select="tns:SvUprOrg">
					<xsl:with-param name="wdth" select="$w" />
				</xsl:apply-templates>

			</xsl:if>
			<xsl:if test="tns:SvedDolzhnFL">
				<div class="title marg-top">Сведения о лице, имеющем право без доверенности действовать от имени юридического лица</div>
				<!--table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
							<td class="graphMain bordered">Сведения о ФИО и (при наличии) ИНН ФЛ</td>
							<td class="graphMain bordered">Сведения о должности ФЛ</td>
							<td class="graphMain bordered">Сведения о контактном телефоне ФЛ</td>
							<td class="graphMain bordered">Сведения о недостоверности данных о лице, имеющем право без доверенности действовать от имени юридического лица</td>
							<td class="graphMain bordered">Сведения о рождении ФЛ</td>
							<td class="graphMain bordered">Сведения о документе, удостоверяющем личность</td>
							<td class="graphMain bordered">Сведения об адресе места жительства в Российской Федерации</td>
							<td class="graphMain bordered">Сведения об адресе места жительства за пределами территории Российской Федерации</td>
							<td class="graphMain bordered">Сведения о дисквалификации</td>
						</tr-->
						<!--xsl:for-each select="tns:SvedDolzhnFL"-->
							<xsl:apply-templates select="tns:SvedDolzhnFL">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						<!--/xsl:for-each-->
					<!--/tbody>
				</table-->
			</xsl:if>
			<xsl:if test="tns:SvUchredit">
				<div class="title marg-top">Сведения об учредителях (участниках) юридического лица</div>
				<div>
					<xsl:apply-templates select="tns:SvUchredit">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvDolyaOOO">
				<div class="title marg-top">Сведения о доле в уставном капитале общества с ограниченной ответственностью, принадлежащей обществу</div>
				<div>
					<xsl:apply-templates select="tns:SvDolyaOOO">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvDerzhReestrAO">
				<div class="title marg-top">Сведения о держателе реестра акционеров акционерного общества</div>
				<div>
					<xsl:apply-templates select="tns:SvDerzhReestrAO">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvOKVED">
				<div class="title marg-top">Сведения о видах экономической деятельности по Общероссийскому классификатору видов экономической деятельности</div>
				<div>
					<xsl:apply-templates select="tns:SvOKVED">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvLicenziya">
				<div class="title marg-top">Сведения о лицензиях, выданных ЮЛ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Серия и номер лицензии</td>
							<td class="graphMain bordered">Дата лицензии</td>
							<td class="graphMain bordered">Дата начала действия лицензии</td>
							<td class="graphMain bordered">Дата окончания действия лицензии</td>
							<td class="graphMain bordered">Наименование лицензируемого вида деятельности, на который выдана лицензия</td>
							<td class="graphMain bordered">Сведения об адресе места осуществления лицензируемого вида деятельности</td>
							<td class="graphMain bordered">Наименование лицензирующего органа, выдавшего или переоформившего лицензию</td>
							<td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи</td>
							<td class="graphMain bordered">ГРН и дата внесения исправления </td>
							<td class="graphMain bordered">Сведения о приостановлении действия лицензии</td>
						</tr>
						<xsl:for-each select="tns:SvLicenziya">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="tns:SvPodrazd">
				<div class="title marg-top">Сведения об обособленных подразделениях юридического лица</div>
				<div>
					<xsl:apply-templates select="tns:SvPodrazd">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:SvReorg">
				<div class="title marg-top">Сведения об участии в реорганизации</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код формы реорганизации (статуса) юридического лица по справочнику СЮЛСТ</td>
							<td class="graphMain bordered">Наименование формы реорганизации (статуса) юридического лица по справочнику СЮЛСТ</td>
							<td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей сведения о начале реорганизации</td>
							<td class="graphMain bordered">ГРН и дата внесения записи, которой в ЕГРЮЛ внесены сведения об изменении состава участвующих в реорганизации юридических лиц </td>
							<td class="graphMain bordered">Сведения о юридических лицах, участвующих  в реорганизации</td>
						</tr>
						<xsl:for-each select="tns:SvReorg">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="tns:SvPredsh">
				<div class="title marg-top">Сведения о правопредшественнике</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Основной государственный регистрационный номер юридического лица</td>
							<td class="graphMain bordered">ИНН юридического лица</td>
							<td class="graphMain bordered">Полное наименование юридического лица</td>
							<td class="graphMain bordered">Сведения о ЮЛ, путем реорганизации которого был создан правопредшественник при реорганизации в форме выделения или разделения с одновременным присоединением или слиянием</td>
							<td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи</td>
							<td class="graphMain bordered">ГРН и дата внесения исправления </td>
						</tr>
						<xsl:for-each select="tns:SvPredsh">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="tns:SvKFHPredsh">
				<div class="title marg-top">Сведения о крестьянском (фермерском) хозяйстве, на базе имущества которого создано юридическое лицо</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">ОГРНИП крестьянского (фермерского) хозяйства</td>
							<td class="graphMain bordered">Сведения о ФИО и (при наличии) ИНН главы КФХ</td>
						</tr>
						<xsl:for-each select="tns:SvKFHPredsh">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="tns:SvPreem">
				<div class="title marg-top">Сведения о правопреемнике</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Основной государственный регистрационный номер юридического лица</td>
							<td class="graphMain bordered">ИНН юридического лица</td>
							<td class="graphMain bordered">Полное наименование юридического лица</td>
							<td class="graphMain bordered">Сведения о ЮЛ, которое было создано в форме слияния с участием правопреемника, или к которому присоединился правопреемник при реорганизации в форме выделения или разделения с одновременным присоединением или слиянием</td>
							<td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи</td>
							<td class="graphMain bordered">ГРН и дата внесения исправления </td>
						</tr>
						<xsl:for-each select="tns:SvPreem">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="tns:SvKFHPreem">
				<div class="title marg-top">Сведения о крестьянском (фермерском) хозяйстве, которые  внесены в ЕГРИП в связи с приведением правового статуса крестьянского (фермерского) хозяйства в соответствие с нормами части первой Гражданского кодекса Российской Федерации</div>
				<div>
					<xsl:apply-templates select="tns:SvKFHPreem">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Сведения о записях, внесенных в ЕГРЮЛ</div>
			<!--table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Системный идентификатор записи</td>
						<td class="graphMain bordered">Государственный регистрационный номер записи</td>
						<td class="graphMain bordered">Дата внесения записи в ЕГРЮЛ</td>
						<td class="graphMain bordered">Сведения о причине внесения записи в ЕГРЮЛ</td>
						<td class="graphMain bordered">Сведения о регистрирующем (налоговом) органе, внесшем запись в ЕГРЮЛ</td>
						<td class="graphMain bordered">Сведения о заявителе</td>
						<td class="graphMain bordered">Сведения о документах, представленных при внесении записи в ЕГРЮЛ</td>
						<td class="graphMain bordered">Сведения о свидетельстве, подтверждающем факт внесения записи в ЕГРЮЛ</td>
						<td class="graphMain bordered">ГРН и дата записи, в которую внесены исправления</td>
						<td class="graphMain bordered">ГРН и дата записи, которая признана недействительной</td>
						<td class="graphMain bordered">Сведения о статусе записи</td>
					</tr>
					<xsl:for-each select=""-->
						<xsl:apply-templates select="tns:SvZapEGRYUL">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					<!--/xsl:for-each>
				</tbody>
			</table-->
		</div>
	</xsl:template>
  <!-- Шаблон для типа tns:AdrRFEGRYULTip -->
  <xsl:template match="tns:AdrMNRF | tns:AdresMZHRF | tns:AdresRF | tns:SvAdrRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:Dom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дом (владение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:Dom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:KodAdrKladr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код адреса по КЛАДР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:KodAdrKladr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:Korpus">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Корпус (строение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:Korpus" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:Kvart">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Квартира (офис и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:Kvart" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:Region">
        <div class="title marg-top">Субъект Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:Region">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:Raion">
        <div class="title marg-top">Район (улус и т.п.)</div>
        <div>
          <xsl:apply-templates select="tns:Raion">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:Gorod">
        <div class="title marg-top">Город (волость и т.п.)</div>
        <div>
          <xsl:apply-templates select="tns:Gorod">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:NaselPunkt">
        <div class="title marg-top">Населенный пункт (село и т.п.)</div>
        <div>
          <xsl:apply-templates select="tns:NaselPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:Ulica">
        <div class="title marg-top">Улица (проспект, переулок и т.п.)</div>
        <div>
          <xsl:apply-templates select="tns:Ulica">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типов tns:AdrInEGRYULTip и AdrMZHInType -->
  <xsl:template match="tns:AdrMNIn | tns:AdrMZHIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:OKSM" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimStran" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:AdrIn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:AdrIn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvYULEGRYULTip -->
  <xsl:template match="tns:DerzhReestrAO | tns:NaimINNDovUpr | tns:NaimINNYUL | tns:UprKompPif">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:OGRN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:OGRN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimYULPoln" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:DrobTip -->
  <xsl:template match="tns:DolyaRublya | tns:DrobProst">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Числитель простой дроби</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:Chislit" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Знаменатель простой дроби</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:Znamenat" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:DolyaUstKapEGRYULTip -->
  <xsl:template match="tns:DolyaUstKap | tns:DolyaUstKapEGRYUL | tns:SvDolyaOOO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номинальная стоимость доли в рублях</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NominStoim" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:RazmerDoli">
        <div class="title marg-top">Размер доли (в процентах или в виде дроби - десятичной или простой) </div>
        <div>
          <xsl:apply-templates select="tns:RazmerDoli">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:GRNDataTip -->
  <xsl:template match="tns:GRNData | tns:GRNDataIzmSostReorgYUL | tns:GRNDataPerv | tns:GRNDataSvidNed">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%"-->
            <xsl:apply-templates select="tns:GRN" />
          <!--/td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%"-->
            <xsl:text> от </xsl:text>
            <xsl:apply-templates select="tns:DataZapisi" mode="russian_date" />
          <!--/td>
        </tr>
      </table>
    </div-->
  </xsl:template>
  <!-- Шаблон для типа tns:IdGRNDataTip -->
  <xsl:template match="*" mode="IdGRNDataTip">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:IdZap" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:DataZap" mode="russian_date" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:GRNDataTip -->
  <xsl:template match="*" mode="GRNDataTip">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%"-->
            <xsl:apply-templates select="tns:GRN"/>
          <!--/td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%"-->
			<xsl:text> от </xsl:text>
            <xsl:apply-templates select="tns:DataZapisi" mode="russian_date" />
          <!--/td>
        </tr>
      </table>
    </div-->
  </xsl:template>
  <!-- Шаблон для типа tns:IdGRNDataTip -->
  <xsl:template match="tns:GRNDataIsprPred | tns:GRNDataNed | tns:GRNDataNedPred">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Системный идентификатор записи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:IdZap" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:GRN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataZap" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:GorodTip -->
  <xsl:template match="tns:Gorod">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента город (город, волость и т.п.)</td>
          <td class="value graphMain" style="width:50%"-->
            <xsl:apply-templates select="tns:TipGorod" />
          <!--/td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование (элемент город) </td>
          <td class="value graphMain" style="width:50%"-->
			<xsl:text> </xsl:text>
            <xsl:apply-templates select="tns:NaimGorod" />
          <!--/td>
        </tr>
      </table>
    </div-->
  </xsl:template>
  <!-- Шаблон для типа tns:LicoUprNaslType -->
  <xsl:template match="tns:LicoUprNasl">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата открытия наследства (дата смерти участника)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataOtkrNasl" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvFL">
        <div class="title marg-top">Сведения о ФИО и (при наличии) ИНН ФЛ</div>
        <div>
          <xsl:apply-templates select="tns:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvRozhdFL">
        <div class="title marg-top">Сведения о рождении ФЛ</div>
        <div>
          <xsl:apply-templates select="tns:SvRozhdFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:UdLichnFL">
        <div class="title marg-top">Сведения о документе, удостоверяющем личность</div>
        <div>
          <xsl:apply-templates select="tns:UdLichnFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:AdresMZHRF">
        <div class="title marg-top">Сведения об адресе места жительства в Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:AdresMZHRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:AdrMZHIn">
        <div class="title marg-top">Сведения об адресе места жительства за пределами территории Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:AdrMZHIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:NaselPunktTip -->
  <xsl:template match="tns:NaselPunkt">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:TipNaselPunkt">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип элемента населенный пункт (поселок, село и т.п.)</td>
            <td class="value graphMain" style="width:50%"-->
              <xsl:apply-templates select="tns:TipNaselPunkt" />
            <!--/td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование (элемент населенный пункт)</td>
          <td class="value graphMain" style="width:50%"-->
			  <xsl:text> </xsl:text>
            <xsl:apply-templates select="tns:NaimNaselPunkt" />
          <!--/td>
        </tr>
      </table>
    </div-->
  </xsl:template>
  <!-- Шаблон для типа tns:PredInYULType -->
  <xsl:template match="tns:PredInYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:GRNDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvFL">
        <div class="title marg-top">Сведения о ФИО и (при наличии) ИНН ФЛ</div>
        <div>
          <xsl:apply-templates select="tns:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvNomTel">
        <div class="title marg-top">Сведения о контактном телефоне ФЛ</div>
        <div>
          <xsl:apply-templates select="tns:SvNomTel">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvRozhdFL">
        <div class="title marg-top">Сведения о рождении ФЛ</div>
        <div>
          <xsl:apply-templates select="tns:SvRozhdFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:UdLichnFL">
        <div class="title marg-top">Сведения о документе, удостоверяющем личность</div>
        <div>
          <xsl:apply-templates select="tns:UdLichnFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:AdresMZHRF">
        <div class="title marg-top">Сведения об адресе места жительства в Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:AdresMZHRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:AdrMZHIn">
        <div class="title marg-top">Сведения об адресе места жительства за пределами территории Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:AdrMZHIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:RaionTip -->
  <xsl:template match="tns:Raion">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента район (район, улус и т.п.)</td>
          <td class="value graphMain" style="width:50%"-->
            <xsl:apply-templates select="tns:TipRaion" />
          <!--/td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование (элемент район)  </td>
          <td class="value graphMain" style="width:50%"-->
			<xsl:text> </xsl:text>
            <xsl:apply-templates select="tns:NaimRaion" />
          <!--/td>
        </tr>
      </table>
    </div-->
  </xsl:template>
  <!-- Шаблон для типа tns:RazmerDoliType -->
  <xsl:template match="tns:RazmerDoli">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Размер доли в процентах</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:Procent" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Размер доли в десятичных дробях</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DrobDesyat" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:DrobProst">
        <div class="title marg-top">Размер доли в простых дробях</div>
        <div>
          <xsl:apply-templates select="tns:DrobProst">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:RegionTip -->
  <xsl:template match="tns:Region">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента регион (республика, край и т.п.)</td>
          <td class="value graphMain" style="width:50%"-->
            <xsl:apply-templates select="tns:TipRegion" />
          <!--/td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование (элемент регион)</td>
          <td class="value graphMain" style="width:50%"-->
			<xsl:text> </xsl:text>
            <xsl:apply-templates select="tns:NaimRegion" />
          <!--/td>
        </tr>
      </table>
    </div-->
  </xsl:template>
  <!-- Шаблон для типа tns:ReshSudTip -->
  <xsl:template match="tns:ReshSud | tns:ReshSudNedAdr | tns:ReshSudNedDanDolzhnFL | tns:ReshSudNedDanUchr | tns:ReshSudNedDanUprOrg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование суда, которым принято решение</td>
          <td class="value graphMain" style="width:50%"-->
            <xsl:apply-templates select="tns:NaimSuda" />
          <!--/td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер решения</td>
          <td class="value graphMain" style="width:50%"-->
			 <xsl:text> № </xsl:text>
            <xsl:apply-templates select="tns:Nomer" />
          <!--/td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата решения</td>
          <td class="value graphMain" style="width:50%"-->
			<xsl:text> от </xsl:text>
            <xsl:apply-templates select="tns:Data" mode="russian_date" />
          <!--/td>
        </tr>
      </table>
    </div-->
  </xsl:template>
  <!-- Шаблон для типа tns:SpObrYULType -->
  <xsl:template match="tns:SpObrYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код способа образования по справочнику СЮЛНД</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodSpObrYUL" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:NaimSpObrYUL">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование способа образования юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:NaimSpObrYUL" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvAdrElPochtyType -->
  <xsl:template match="tns:SvAdrElPochty">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Адрес электронной почты</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:E-mail" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической  ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
 <!-- Шаблон для типа tns:SvAdresYULType -->
  <xsl:template match="tns:SvAdresYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:AdresRF">
        <div class="title marg-top">Адрес (место нахождения) юридического лица</div>
        <div>
          <xsl:apply-templates select="tns:AdresRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvNedAdresUL">
        <div class="title marg-top">Сведения о недостоверности адреса</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Признак недостоверности адреса </td>
              <td class="graphMain bordered">Текст о недостоверности сведений, выводимый в выписке в строке с наименованием «Дополнительные сведения»</td>
              <td class="graphMain bordered">Сведения о решении суда, на основании которого адрес признан недостоверным</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи</td>
              <td class="graphMain bordered">ГРН и дата внесения исправления </td>
            </tr>
            <xsl:for-each select="tns:SvNedAdresUL">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="tns:SvReshIzmMN">
        <div class="title marg-top">Сведения о принятии юридическим лицом решения об изменении места нахождения</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Текст, выводимый в выписке в строке с наименованием «Дополнительные сведения»</td>
              <td class="graphMain bordered">Субъект Российской Федерации</td>
              <td class="graphMain bordered">Район (улус и т.п.)</td>
              <td class="graphMain bordered">Город (волость и т.п.)</td>
              <td class="graphMain bordered">Населенный пункт (село и т.п.)</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи</td>
              <td class="graphMain bordered">ГРН и дата внесения исправления </td>
            </tr>
            <xsl:for-each select="tns:SvReshIzmMN">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvDerzhReestrAOType -->
  <xsl:template match="tns:SvDerzhReestrAO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:GRNDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:DerzhReestrAO">
        <div class="title marg-top">Наименование и (при наличии) ОГРН и ИНН держателе реестра акционеров акционерного общества</div>
        <div>
          <xsl:apply-templates select="tns:DerzhReestrAO">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvDiskvType -->
  <xsl:template match="tns:SvDiskv">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:DataNachDiskv" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:DataOkonchDiskv" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:DataResh" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvDolzhnType -->
  <xsl:template match="tns:SvDolzhn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер индивидуального предпринимателя - управляющего юридическим лицом</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:OGRNIP" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вид должностного лица по справочнику СКФЛЮЛ (указывается код по справочнику)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:VidDolzhn" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида должностного лица по справочнику СКФЛЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimVidDolzhn" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование должности</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimDolzhn" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvDovUprFLType -->
  <xsl:template match="tns:SvDovUprFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:GRNDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvFL">
        <div class="title marg-top">Сведения о ФИО и (при наличии) ИНН ФЛ</div>
        <div>
          <xsl:apply-templates select="tns:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvRozhdFL">
        <div class="title marg-top">Сведения о рождении ФЛ</div>
        <div>
          <xsl:apply-templates select="tns:SvRozhdFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:UdLichnFL">
        <div class="title marg-top">Сведения о документе, удостоверяющем личность</div>
        <div>
          <xsl:apply-templates select="tns:UdLichnFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:AdresMZHRF">
        <div class="title marg-top">Сведения об адресе места жительства в Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:AdresMZHRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:AdrMZHIn">
        <div class="title marg-top">Сведения об адресе места жительства за пределами территории Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:AdrMZHIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvDovUprYULType -->
  <xsl:template match="tns:SvDovUprYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:GRNDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:NaimINNDovUpr">
        <div class="title marg-top">Сведения о наименовании и (при наличии) ОГРН и ИНН ЮЛ</div>
        <div>
          <xsl:apply-templates select="tns:NaimINNDovUpr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvFIOINNType -->
  <xsl:template match="tns:SvFIOINN">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:Familiya" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:Imya" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:Otchestvo" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:INNFL" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvFLEGRYULTip -->
  <xsl:template match="tns:SvFL | tns:SvNotarius">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <!--xsl:if test="tns:Familiya">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%"-->
              <xsl:apply-templates select="tns:Familiya" />
            <!--/td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:Imya">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%"-->
		      <xsl:text> </xsl:text>
              <xsl:apply-templates select="tns:Imya" />
            <!--/td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:Otchestvo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%"-->
            <xsl:text> </xsl:text>
              <xsl:apply-templates select="tns:Otchestvo" />
            <!--/td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:INNFL">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН ФЛ</td>
            <td class="value graphMain" style="width:50%"-->
            <xsl:text> </xsl:text>
              <xsl:apply-templates select="tns:INNFL" />
            <!--/td>
          </tr>
        </table>
      </xsl:if-->
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
	<!-- Шаблон для типа tns:SvFL -->
	<xsl:template match="*" mode="SvFL">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения о ФИО и (при наличии) ИНН ФЛ</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Фамилия</td>
						<td class="graphMain bordered">Имя</td>
						<td class="graphMain bordered">Отчество</td>
						<td class="graphMain bordered">ИНН ФЛ</td>
						<td class="graphMain bordered">ГРН и дата внесения исправления </td>
					</tr>
					<xsl:for-each select="tns:SvFIOINN">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<xsl:if test="tns:SvRozhd">
				<div class="title marg-top">Сведения о рождении</div>
				<div>
					<xsl:apply-templates select="tns:SvRozhd">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:UdLichnFL">
				<div class="title marg-top">Сведения о документе, удостоверяющем личность</div>
				<div>
					<xsl:apply-templates select="tns:UdLichnFL">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:AdresMZHRF">
				<div class="title marg-top">Сведения об адресе места жительства в Российской Федерации</div>
				<div>
					<xsl:apply-templates select="tns:AdresMZHRF">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:AdrMZHIn">
				<div class="title marg-top">Сведения об адресе места жительства за пределами Российской Федерации</div>
				<div>
					<xsl:apply-templates select="tns:AdrMZHIn">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
  <!-- Шаблон для типа tns:SvFLOsushchPrType -->
  <xsl:template match="tns:SvFLOsushchPr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvRozhdFL">
            <xsl:apply-templates select="tns:SvRozhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:UdLichnFL">
            <xsl:apply-templates select="tns:UdLichnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:AdresMZHRF">
            <xsl:apply-templates select="tns:AdresMZHRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:AdrMZHIn">
            <xsl:apply-templates select="tns:AdrMZHIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvFilialType -->
  <xsl:template match="tns:SvFilial">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvNaim">
            <xsl:apply-templates select="tns:SvNaim">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:AdrMNRF">
            <xsl:apply-templates select="tns:AdrMNRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:AdrMNIn">
            <xsl:apply-templates select="tns:AdrMNIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvUchetNOFilial">
            <xsl:apply-templates select="tns:SvUchetNOFilial">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvKFHPredshType -->
  <xsl:template match="tns:SvKFHPredsh">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:OGRNIP" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvKFHPreemType -->
  <xsl:template match="tns:SvKFHPreem">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ОГРНИП крестьянского (фермерского) хозяйства</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:OGRNIP" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:SvFL">
        <div class="title marg-top">Сведения о ФИО и (при наличии) ИНН главы КФХ</div>
        <div>
          <xsl:apply-templates select="tns:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvLicenziyaType -->
  <xsl:template match="tns:SvLicenziya">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NomLic" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:DataLic" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:DataNachLic" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:DataOkonchLic" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="tns:NaimLicVidDeyat">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="tns:MestoDeistLic">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:LicoVydLic" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvPriostLic">
            <xsl:apply-templates select="tns:SvPriostLic">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNOTip -->
  <xsl:template match="tns:SvNO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа по справочнику СОУН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodNO" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование налогового органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimNO" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNPAUtvTUType -->
  <xsl:template match="tns:SvNPAUtvTU">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование государственного органа, утвердившего типовой устав</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimGOUtvTU" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вид нормативного правового акта об утверждении типового устава</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:VidNPA" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:NaimNPA">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование нормативного правового акта об утверждении типового устава</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:NaimNPA" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер нормативного правового акта об утверждении типового устава</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NomerNPA" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата нормативного правового акта об утверждении типового устава</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataNPA" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:NomerPril">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер приложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:NomerPril" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNaimPodrazdTip -->
  <xsl:template match="tns:SvNaim">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimPoln" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNaimPIFType -->
  <xsl:template match="tns:SvNaimPIF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Название (индивидуальное обозначение) паевого инвестиционного фонда</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimPIF" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNaimYULType -->
  <xsl:template match="tns:SvNaimYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица на русском языке</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimYULPoln" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:NaimYULSokr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Сокращенное наименование юридического лица на русском языке</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:NaimYULSokr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNedAdresULType -->
  <xsl:template match="tns:SvNedAdresUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:PriznNedAdresUL" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:TekstNedAdresUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:ReshSudNedAdr">
            <xsl:apply-templates select="tns:ReshSudNedAdr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNedDanDolzhnFLType -->
  <xsl:template match="tns:SvNedDanDolzhnFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:PriznNedDanDolzhnFL" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:TekstNedDanDolzhnFL" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:ReshSudNedDanDolzhnFL">
            <xsl:apply-templates select="tns:ReshSudNedDanDolzhnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNedDanUchrTip -->
  <xsl:template match="tns:SvNedDanUchr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="tns:PriznNedDanUchr='1'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:when test="tns:PriznNedDanUchr='2'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:when test="tns:PriznNedDanUchr='3'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="tns:PriznNedDanUchr" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:TekstNedDanUchr" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:ReshSudNedDanUchr">
            <xsl:apply-templates select="tns:ReshSudNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNedDanUprOrgType -->
  <xsl:template match="tns:SvNedDanUprOrg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:PriznNedDanUprOgr" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:TekstNedDanUprOrg" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:ReshSudNedDanUprOrg">
            <xsl:apply-templates select="tns:ReshSudNedDanUprOrg">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNomTelTip -->
  <xsl:template match="tns:SvNomTel">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Контактный телефон</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NomTel" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvNotUdDogZalTip (таблица) -->
  <xsl:template match="tns:SvNotUdDogZal">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:Nomer" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:Data" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:SvNotarius">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
	<!-- Шаблон для типа tns:SvNotUdDogZalTip (ветка) -->
	<xsl:template match="*" mode="SvNotUdDogZal">
	<xsl:param name="wdth" select="0"/>
	<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер договора залога</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:Nomer"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата договора залога</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:Data" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tns:SvNotarius">
				<div class="title marg-top">ФИО и (при наличии) ИНН нотариуса, удостоверившего договор залога</div>
				<div>
					<xsl:apply-templates select="tns:SvNotarius">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
  <!-- Шаблон для типа tns:SvOKVEDType -->
  <xsl:template match="tns:SvOKVED">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:SvOKVEDOsn">
        <div class="title marg-top">Сведения об основном виде деятельности</div>
        <div>
          <xsl:apply-templates select="tns:SvOKVEDOsn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvOKVEDDop">
        <div class="title marg-top">Сведения о дополнительном виде деятельности</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Код по Общероссийскому классификатору видов экономической деятельности</td>
              <td class="graphMain bordered">Наименование вида деятельности по Общероссийскому классификатору видов экономической деятельности</td>
              <td class="graphMain bordered">Признак версии Общероссийского классификатора видов экономической деятельности</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи</td>
              <td class="graphMain bordered">ГРН и дата внесения исправления </td>
            </tr>
            <xsl:for-each select="tns:SvOKVEDDop">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvOKVEDTip -->
  <xsl:template match="tns:SvOKVEDDop | tns:SvOKVEDOsn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:KodOKVED" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NaimOKVED" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:PrVersOKVED" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvObrYULType -->
  <xsl:template match="tns:SvObrYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:OGRN" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата присвоения ОГРН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataOGRN" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:RegNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регистрационный номер, присвоенный российскому юридическому лицу до 1 июля 2002 года, или регистрационный номер юридического лица на территории Республики Крым или территории города федерального значения Севастополя на день принятия в РФ и образования в составе РФ новых субъектов - Республики Крым и города федерального значения Севастополя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:RegNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:DataReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата регистрации юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:DataReg" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:NaimRO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование органа, зарегистрировавшего юридическое лицо</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:NaimRO" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:SpObrYUL">
        <div class="title marg-top">Способ образования юридического лица</div>
        <div>
          <xsl:apply-templates select="tns:SpObrYUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvObremTip -->
  <xsl:template match="tns:SvObrem">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:VidObrem" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="tns:SrokObremeneniya">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:ReshSud">
            <xsl:apply-templates select="tns:ReshSud">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvZalogDerzhFL">
            <xsl:apply-templates select="tns:SvZalogDerzhFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvZalogDerzhYUL">
            <xsl:apply-templates select="tns:SvZalogDerzhYUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvOrgFSSType -->
  <xsl:template match="tns:SvOrgFSS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код по справочнику СТОФСС</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodFSS" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimFSS" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvOrgOsushchPrType -->
  <xsl:template match="tns:SvOrgOsushchPr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NaimINNYUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvOrgPFType -->
  <xsl:template match="tns:SvOrgPF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код по справочнику СТОПФ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodPF" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimPF" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvPodrazdType -->
  <xsl:template match="tns:SvPodrazd">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:SvFilial">
        <div class="title marg-top">Сведения о филиалах юридического лица</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном филиале</td>
              <td class="graphMain bordered">Сведения о наименовании филиала</td>
              <td class="graphMain bordered">Адрес (место расположения) на территории Российской Федерации</td>
              <td class="graphMain bordered">Адрес (место расположения) за пределами территории Российской Федерации</td>
              <td class="graphMain bordered">Сведения об учете в налоговом органе по месту нахождения филиала</td>
            </tr>
            <xsl:for-each select="tns:SvFilial">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="tns:SvPredstav">
        <div class="title marg-top">Сведения о представительствах юридического лица</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном представительстве</td>
              <td class="graphMain bordered">Сведения о наименовании представительства</td>
              <td class="graphMain bordered">Адрес (место расположения) на территории Российской Федерации</td>
              <td class="graphMain bordered">Адрес (место расположения) за пределами территории Российской Федерации</td>
              <td class="graphMain bordered">Сведения об учете в налоговом органе по месту нахождения представительства</td>
            </tr>
            <xsl:for-each select="tns:SvPredstav">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvPredYULType -->
  <xsl:template match="tns:SvPredYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование представительства или филиала в Российской Федерации, через которое иностранное ЮЛ осуществляет полномочия управляющей организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimPredYUL" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvPredshType -->
  <xsl:template match="tns:SvPredsh">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:OGRN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:INN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NaimYULPoln" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvYULslozhnReorg">
            <xsl:apply-templates select="tns:SvYULslozhnReorg">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvPredstavType -->
  <xsl:template match="tns:SvPredstav">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvNaim">
            <xsl:apply-templates select="tns:SvNaim">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:AdrMNRF">
            <xsl:apply-templates select="tns:AdrMNRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:AdrMNIn">
            <xsl:apply-templates select="tns:AdrMNIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvUchetNOPredstav">
            <xsl:apply-templates select="tns:SvUchetNOPredstav">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvPreemType -->
  <xsl:template match="tns:SvPreem">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:OGRN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:INN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NaimYULPoln" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvYULslozhnReorg">
            <xsl:apply-templates select="tns:SvYULslozhnReorg">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvPrekrULType -->
  <xsl:template match="tns:SvPrekrUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата прекращения юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataPrekrUL" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код способа прекращения по справочнику СЮЛПД</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodSpPrekrUL" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование способа прекращения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimSpPrekrUL" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:SvRegOrg">
        <div class="title marg-top">Сведения о регистрирующем (налоговом) органе, внесшем запись о прекращении юридического лица</div>
        <div>
          <xsl:apply-templates select="tns:SvRegOrg">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvPriostLicType -->
  <xsl:template match="tns:SvPriostLic">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <!--table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата приостановления действия лицензии</td>
          <td class="value graphMain" style="width:50%"-->
            <xsl:apply-templates select="tns:DataPriostLic" mode="russian_date" />
          <!--/td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование лицензирующего органа, приостановившего действие лицензии</td>
          <td class="value graphMain" style="width:50%"-->
          <xsl:text> </xsl:text>
            <xsl:apply-templates select="tns:LicoOrgPriostLic" />
          <!--/td>
        </tr>
      </table-->
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvRegFSSType -->
  <xsl:template match="tns:SvRegFSS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер в исполнительном органе Фонда социального страхования Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:RegNomFSS" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата регистрации юридического лица в качестве страхователя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataReg" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:SvOrgFSS">
        <div class="title marg-top">Сведения об  исполнительном органе Фонда социального страхования Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:SvOrgFSS">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvRegInYULEGRYULTip -->
  <xsl:template match="tns:SvRegIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код страны происхождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:OKSM" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны происхождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimStran" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:DataReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата регистрации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:DataReg" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:RegNomer">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регистрационный номер</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:RegNomer" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:NaimRegOrg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование регистрирующего органа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:NaimRegOrg" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:AdrStr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес (место нахождения) в стране происхождения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:AdrStr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvRegOrgType -->
  <xsl:template match="*" mode="SvRegOrgType">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа по справочнику СОУН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodNO" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование регистрирующего (налогового) органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimNO" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:AdrRO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес регистрирующего органа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:AdrRO" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
	<!-- Шаблон для типа tns:SvRegOrgTip -->
	<xsl:template match="tns:SvRegOrg">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код органа по справочнику СОУН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:KodNO"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование регистрирующего (налогового) органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:NaimNO"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
  <!-- Шаблон для типа tns:SvRegPFType -->
  <xsl:template match="tns:SvRegPF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер в территориальном органе Пенсионного фонда Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:RegNomPF" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата регистрации юридического лица в качестве страхователя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataReg" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:SvOrgPF">
        <div class="title marg-top">Сведения о территориальном органе Пенсионного фонда Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:SvOrgPF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvRegStaryeType -->
  <xsl:template match="tns:SvRegStarye">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:RegNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регистрационный номер, присвоенный юридическому лицу до 1 июля 2002 года</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:RegNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:DataReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата регистрации юридического лица до 1 июля 2002 года</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:DataReg" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:NaimRO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование органа, зарегистрировавшего юридическое лицо до 1 июля 2002 года</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:NaimRO" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvReorgType -->
  <xsl:template match="tns:SvReorg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:KodStatusYUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NaimStatusYUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIzmSostReorgYUL">
            <xsl:apply-templates select="tns:GRNDataIzmSostReorgYUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvReorgYUL">
            <xsl:apply-templates select="tns:SvReorgYUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvReorgYULType -->
  <xsl:template match="tns:SvReorgYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:OGRN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:INN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NaimYULPoln" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:SostYULposle" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvReshIsklULType -->
  <xsl:template match="tns:SvReshIsklUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <xsl:for-each select="*">
		<xsl:if test="position() != 1">, </xsl:if>
		<xsl:choose>
			<xsl:when test="contains(local-name(), 'Data')">
				<xsl:apply-templates select="." mode="russian_date"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates select="."/>
			</xsl:otherwise>
		</xsl:choose>
    </xsl:for-each>
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataResh" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NomerResh" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата публикации решения </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataPublikacii" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер журнала, в котором опубликовано решение</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NomerZhurnala" />
          </td>
        </tr>
      </table>
    </div-->
  </xsl:template>
  <!-- Шаблон для типа tns:SvReshIzmMNType -->
  <xsl:template match="tns:SvReshIzmMN">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:TekstReshIzmMN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:Region">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:Raion">
            <xsl:apply-templates select="tns:Raion">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:Gorod">
            <xsl:apply-templates select="tns:Gorod">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:NaselPunkt">
            <xsl:apply-templates select="tns:NaselPunkt">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvRozhdType -->
  <xsl:template match="tns:SvRozhd">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataRozhd" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Место рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:MestoRozhd" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:PrDataRozhd">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак полноты представляемой даты рождения физического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:PrDataRozhd" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvRozhdEGRYULTip -->
  <xsl:template match="tns:SvRozhdFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataRozhd" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Место рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:MestoRozhd" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:PrDataRozhd">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак полноты представляемой даты рождения физического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:PrDataRozhd" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvStatusType -->
  <xsl:template match="tns:SvStatus">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:KodStatusUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NaimStatusUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvReshIsklUL">
            <xsl:apply-templates select="tns:SvReshIsklUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataIspr">
            <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvStatusZapType -->
  <xsl:template match="tns:SvStatusZap">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:GRNDataNed">
        <div class="title marg-top">ГРН и дата внесения записи, которой запись признана недействительной</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataNed">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата записи, которой внесены исправления в связи с технической ошибкой</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Системный идентификатор записи</td>
              <td class="graphMain bordered">Государственный регистрационный номер записи</td>
              <td class="graphMain bordered">Дата внесения записи в ЕГРЮЛ</td>
            </tr>
            <xsl:for-each select="tns:GRNDataIspr">
              <xsl:apply-templates select="." mode="IdGRNDataTip">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvSvidType -->
  <xsl:template match="tns:SvSvid">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:Seriya" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:Nomer" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:DataVydSvid" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataSvidNed">
            <xsl:apply-templates select="tns:GRNDataSvidNed">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvTipUstavType -->
  <xsl:template match="tns:SvTipUstav">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:SvNPAUtvTU">
        <div class="title marg-top">Сведения о нормативном правовом акте об утверждении типового устава</div>
        <div>
          <xsl:apply-templates select="tns:SvNPAUtvTU">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvUchetNOType -->
  <xsl:template match="tns:SvUchetNO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:INN" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">КПП юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KPP" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата постановки на учет в налоговом органе</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataPostUch" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Сведения о налоговом органе, в котором юридическое лицо состоит (для ЮЛ, прекративших деятельность - состояло) на учете</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:SvNO" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvUchetNOPodrazdTip -->
  <xsl:template match="tns:SvUchetNOFilial | tns:SvUchetNOPredstav">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">КПП филиала/представительства</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KPP" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата постановки на учет в налоговом органе</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataPostUch" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:SvNO">
        <div class="title marg-top">Сведения о налоговом органе по месту нахождения филиала/представительства</div>
        <div>
          <xsl:apply-templates select="tns:SvNO">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvUchreditType -->
  <xsl:template match="tns:SvUchredit">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:UchrYULRos">
        <div class="title marg-top">Сведения об учредителе (участнике) - российском юридическом лице</div>
        <!--table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о наименовании и (при наличии) ОГРН и ИНН ЮЛ</td>
              <td class="graphMain bordered">Сведения о регистрации учредителя (участника) до 01.07.2002 г</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике) </td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
            </tr-->
            
              <xsl:apply-templates select="tns:UchrYULRos">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>

          <!--/tbody>
        </table-->
      </xsl:if>
      <xsl:if test="tns:UchrYULIn">
        <div class="title marg-top">Сведения об учредителе (участнике) - иностранном юридическом лице</div>
        <!--table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о наименовании и (при наличии) ИНН ЮЛ</td>
              <td class="graphMain bordered">Сведения о регистрации в стране происхождения</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике) </td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
            </tr>
            <xsl:for-each select=""-->
              <xsl:apply-templates select="tns:UchrYULIn">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            <!--/xsl:for-each>
          </tbody>
        </table-->
      </xsl:if>
      <xsl:if test="tns:UchrFL">
        <div class="title marg-top">Сведения об учредителе (участнике) - физическом лице</div>
        <!--table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о ФИО и (при наличии) ИНН ФЛ</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике) </td>
              <td class="graphMain bordered">Сведения о рождении ФЛ</td>
              <td class="graphMain bordered">Сведения о документе, удостоверяющем личность</td>
              <td class="graphMain bordered">Сведения об адресе места жительства в Российской Федерации</td>
              <td class="graphMain bordered">Сведения об адресе места жительства за пределами территории Российской Федерации</td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
              <td class="graphMain bordered">Сведения о доверительном управляющем - ЮЛ </td>
              <td class="graphMain bordered">Сведения о доверительном управляющем - ФЛ</td>
              <td class="graphMain bordered">Сведения о лице, осуществляющем управление долей, переходящей в порядке наследования</td>
            </tr>
            <xsl:for-each select=""-->
              <xsl:apply-templates select="tns:UchrFL">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            <!--/xsl:for-each>
          </tbody>
        </table-->
      </xsl:if>
      <xsl:if test="tns:UchrRFSubMO">
        <div class="title marg-top">Сведения об учредителе (участнике) - Российской Федерации, субъекте Российской Федерации, муниципальном образовании</div>
        <!--table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о виде учредителя (участника) и (при необходимости) наименовании муниципального образования и региона</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике) </td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения об органе государственной власти, органе местного самоуправления или о юридическом лице, осуществляющем права учредителя (участника)</td>
              <td class="graphMain bordered">Сведения о физическом лице, осуществляющем права учредителя (участника)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
            </tr>
            <xsl:for-each select=""-->
              <xsl:apply-templates select="tns:UchrRFSubMO">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            <!--/xsl:for-each>
          </tbody>
        </table-->
      </xsl:if>
      <xsl:if test="tns:UchrPIF">
        <div class="title marg-top">Сведения о паевом инвестиционном фонде, в состав имущества которого включена доля в уставном капитале </div>
        <!--table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о названии (индивидуальном обозначении) паевого инвестиционного фонда</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике) </td>
              <td class="graphMain bordered">Сведения об управляющей компании паевого инвестиционного фонда</td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
            </tr>
            <xsl:for-each select=""-->
              <xsl:apply-templates select="tns:UchrPIF">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            <!--/xsl:for-each>
          </tbody>
        </table-->
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvUprKompPIFType -->
  <xsl:template match="tns:SvUprKompPIF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:GRNDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:UprKompPif">
        <div class="title marg-top">Наименование и (при наличии) ОГРН и ИНН управляющей компании паевого инвестиционного фонда</div>
        <div>
          <xsl:apply-templates select="tns:UprKompPif">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvUprOrgType -->
  <xsl:template match="tns:SvUprOrg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
	<div class="title marg-top" style="background-color: #aaa;"><xsl:value-of select="position()"/></div>
          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:apply-templates select="tns:NaimINNYUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:if test="tns:SvRegIn">
            <xsl:apply-templates select="tns:SvRegIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvNedDanUprOrg">
            <xsl:apply-templates select="tns:SvNedDanUprOrg">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvPredYUL">
            <xsl:apply-templates select="tns:SvPredYUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvAdrRF">
            <xsl:apply-templates select="tns:SvAdrRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvNomTel">
            <xsl:apply-templates select="tns:SvNomTel">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:PredInYUL">
            <xsl:apply-templates select="tns:PredInYUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

    </div>
  </xsl:template>
	<!-- Шаблон для типа tns:SvUprOrgType_1 -->
	<xsl:template match="*" mode="SvUprOrgType_1">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tns:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:OGRN" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tns:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:INN" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:NaimYULPoln"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
  <!-- Шаблон для типа tns:SvUstKapType -->
  <xsl:template match="tns:SvUstKap">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида капитала (УСТАВНЫЙ КАПИТАЛ/ СКЛАДОЧНЫЙ КАПИТАЛ/ УСТАВНЫЙ ФОНД/ ПАЕВЫЕ ВЗНОСЫ/ ПАЕВОЙ ФОНД</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimVidKap" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Размер в рублях</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:SumKap" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:DolyaRublya">
        <div class="title marg-top">Доля рубля в капитале</div>
        <div>
          <xsl:apply-templates select="tns:DolyaRublya">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvedUmUK">
        <div class="title marg-top">Сведения о нахождении хозяйственного общества в процессе уменьшения уставного капитала</div>
        <div>
          <xsl:apply-templates select="tns:SvedUmUK">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvYULType_1 -->
  <xsl:template match="*" mode="shortSvYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:OGRN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:OGRN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimYULPoln" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvYULslozhnReorgType -->
  <xsl:template match="tns:SvYULslozhnReorg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:OGRN" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimYULPoln" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvZalogDerzhFLType -->
  <xsl:template match="tns:SvZalogDerzhFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:GRNDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvFL">
        <div class="title marg-top">Сведения о ФИО и (при наличии) ИНН ФЛ</div>
        <div>
          <xsl:apply-templates select="tns:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvRozhdFL">
        <div class="title marg-top">Сведения о рождении ФЛ</div>
        <div>
          <xsl:apply-templates select="tns:SvRozhdFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:UdLichnFL">
        <div class="title marg-top">Сведения о документе, удостоверяющем личность</div>
        <div>
          <xsl:apply-templates select="tns:UdLichnFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:AdresMZHRF">
        <div class="title marg-top">Сведения об адресе места жительства в Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:AdresMZHRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:AdrMZHIn">
        <div class="title marg-top">Сведения об адресе места жительства за пределами территории Российской Федерации</div>
        <div>
          <xsl:apply-templates select="tns:AdrMZHIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvNotUdDogZal">
        <div class="title marg-top">Сведения о нотариальном удостоверении договора залога</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Номер договора залога</td>
              <td class="graphMain bordered">Дата договора залога</td>
              <td class="graphMain bordered">ФИО и (при наличии) ИНН нотариуса, удостоверившего договор залога</td>
            </tr>
            <xsl:for-each select="tns:SvNotUdDogZal">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvZalogDerzhYULType -->
  <xsl:template match="tns:SvZalogDerzhYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:GRNDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="tns:GRNDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:NaimINNYUL">
        <div class="title marg-top">Сведения о наименовании и (при наличии) ОГРН и ИНН ЮЛ</div>
        <div>
          <xsl:apply-templates select="tns:NaimINNYUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvRegIn">
        <div class="title marg-top">Сведения о регистрации в стране происхождения</div>
        <div>
          <xsl:apply-templates select="tns:SvRegIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:SvNotUdDogZal">
        <div class="title marg-top">Сведения о нотариальном удостоверении договора залога</div>
        <div>
          <xsl:apply-templates select="tns:SvNotUdDogZal" mode="SvNotUdDogZal">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvZapEGRYULType -->
  <xsl:template match="tns:SvZapEGRYUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
    <div class="title marg-top" style="background-color: #aaa;"><xsl:value-of select="position()"/></div>
		
		<table>
          <tr>
            <td class="annot graphMain" style="width:50%">Системный идентификатор записи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:IdZap" />
            </td>
          </tr>
        </table>
    
		<table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:GRN" />
            </td>
          </tr>
        </table>
          
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:DataZap" mode="russian_date" />
            </td>
          </tr>
        </table>

          <xsl:apply-templates select="tns:VidZap">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:apply-templates select="tns:SvRegOrg">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:if test="tns:SvZayavFL">
            <xsl:apply-templates select="tns:SvZayavFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvedPredDok">
            <xsl:apply-templates select="tns:SvedPredDok">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvSvid">
            <xsl:apply-templates select="tns:SvSvid">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:GRNDataIsprPred">
            <xsl:apply-templates select="tns:GRNDataIsprPred">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:GRNDataNedPred">
            <xsl:apply-templates select="tns:GRNDataNedPred">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvStatusZap">
            <xsl:apply-templates select="tns:SvStatusZap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvZayavFLType -->
  <xsl:template match="tns:SvZayavFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:VidZayav">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvYUL">
            <xsl:apply-templates select="tns:SvYUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvUprOrg">
            <xsl:apply-templates select="tns:SvUprOrg" mode="SvUprOrgType_1">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:SvFL" mode="SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvedDolzhnFLType -->
  <xsl:template match="tns:SvedDolzhnFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
	<div class="title marg-top" style="background-color: #aaa;"><xsl:value-of select="position()"/></div>
          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:apply-templates select="tns:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:apply-templates select="tns:SvDolzhn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:if test="tns:SvNomTel">
            <xsl:apply-templates select="tns:SvNomTel">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvNedDanDolzhnFL">
            <xsl:apply-templates select="tns:SvNedDanDolzhnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvRozhdFL">
            <xsl:apply-templates select="tns:SvRozhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:UdLichnFL">
            <xsl:apply-templates select="tns:UdLichnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:AdresMZHRF">
            <xsl:apply-templates select="tns:AdresMZHRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:AdrMZHIn">
            <xsl:apply-templates select="tns:AdrMZHIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvDiskv">
            <xsl:apply-templates select="tns:SvDiskv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvedPredDokType -->
  <xsl:template match="tns:SvedPredDok">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NaimDok" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NomDok" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:DataDok" mode="russian_date" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:SvedUmUKType -->
  <xsl:template match="tns:SvedUmUK">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Величина, на которую уменьшается уставный капитал (в рублях)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:VelUmUK" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата принятия решения об уменьшении уставного капитала</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:DataResh" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:GRNData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
        <div>
          <xsl:apply-templates select="tns:GRNData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="tns:GRNDataIspr">
        <div class="title marg-top">ГРН и дата внесения исправления </div>
        <div>
          <xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:UchrFLType -->
  <xsl:template match="tns:UchrFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
    <div class="title marg-top" style="background-color: #aaa;"><xsl:value-of select="position()"/></div>

          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:apply-templates select="tns:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:if test="tns:SvNedDanUchr">
            <xsl:apply-templates select="tns:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvRozhdFL">
            <xsl:apply-templates select="tns:SvRozhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:UdLichnFL">
            <xsl:apply-templates select="tns:UdLichnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:AdresMZHRF">
            <xsl:apply-templates select="tns:AdresMZHRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:AdrMZHIn">
            <xsl:apply-templates select="tns:AdrMZHIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:DolyaUstKap">
            <xsl:apply-templates select="tns:DolyaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvObrem">
            <xsl:apply-templates select="tns:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvDovUprYUL">
            <xsl:apply-templates select="tns:SvDovUprYUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvDovUprFL">
            <xsl:apply-templates select="tns:SvDovUprFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:LicoUprNasl">
            <xsl:apply-templates select="tns:LicoUprNasl">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
          
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:UchrPIFType -->
  <xsl:template match="tns:UchrPIF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
    <div class="title marg-top" style="background-color: #aaa;"><xsl:value-of select="position()"/></div>

          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:apply-templates select="tns:SvNaimPIF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:if test="tns:SvNedDanUchr">
            <xsl:apply-templates select="tns:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:apply-templates select="tns:SvUprKompPIF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:if test="tns:DolyaUstKap">
            <xsl:apply-templates select="tns:DolyaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvObrem">
            <xsl:apply-templates select="tns:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:UchrRFSubMOType -->
  <xsl:template match="tns:UchrRFSubMO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
    <div class="title marg-top" style="background-color: #aaa;"><xsl:value-of select="position()"/></div>

          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:apply-templates select="tns:VidNaimUchr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:if test="tns:SvNedDanUchr">
            <xsl:apply-templates select="tns:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:DolyaUstKap">
            <xsl:apply-templates select="tns:DolyaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvOrgOsushchPr">
            <xsl:apply-templates select="tns:SvOrgOsushchPr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvFLOsushchPr">
            <xsl:apply-templates select="tns:SvFLOsushchPr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvObrem">
            <xsl:apply-templates select="tns:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:UchrYULInType -->
  <xsl:template match="tns:UchrYULIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
    <div class="title marg-top" style="background-color: #aaa;"><xsl:value-of select="position()"/></div>

          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:apply-templates select="tns:NaimINNYUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>

          <xsl:if test="tns:SvRegIn">
            <xsl:apply-templates select="tns:SvRegIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvNedDanUchr">
            <xsl:apply-templates select="tns:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:DolyaUstKap">
            <xsl:apply-templates select="tns:DolyaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

          <xsl:if test="tns:SvObrem">
            <xsl:apply-templates select="tns:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>

    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:UchrYULRosType -->
  <xsl:template match="tns:UchrYULRos">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
    <div class="title marg-top" style="background-color: #aaa;"><xsl:value-of select="position()"/></div>
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="tns:GRNDataPerv">
            <xsl:apply-templates select="tns:GRNDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="tns:NaimINNYUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvRegStarye">
            <xsl:apply-templates select="tns:SvRegStarye">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvNedDanUchr">
            <xsl:apply-templates select="tns:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:DolyaUstKapEGRYUL">
            <xsl:apply-templates select="tns:DolyaUstKapEGRYUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="tns:SvObrem">
            <xsl:apply-templates select="tns:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
	<!-- Шаблон для типов tns:UdLichnEGRYULTip и tns:UdLichnFLType -->
	<xsl:template match="tns:UdLichnFL">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида документа по справочнику СПДУЛ </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:KodVidDok"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование вида документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:NaimDok"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Серия и номер документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tns:SerNomDok"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tns:DataDok">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:DataDok" mode="russian_date" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tns:VydDok">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:VydDok" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tns:KodVydDok">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код подразделения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tns:KodVydDok" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tns:GRNData">
				<div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи</div>
				<div>
					<xsl:apply-templates select="tns:GRNData">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tns:GRNDataIspr">
				<div class="title marg-top">ГРН и дата внесения исправления </div>
				<div>
					<xsl:apply-templates select="tns:GRNDataIspr" mode="GRNDataTip">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
  <!-- Шаблон для типа tns:UlicaTip -->
  <xsl:template match="tns:Ulica">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="tns:TipUlica">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип адресного объекта улица (улица, проспект,
                        переулок и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:TipUlica" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование (элемент улица) </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimUlica" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:VidNaimUchrType -->
  <xsl:template match="tns:VidNaimUchr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида учредителя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodUchrRFSubMO" />
          </td>
        </tr>
      </table>
      <xsl:if test="tns:NaimMO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование муниципального образования</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:NaimMO" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:KodRegion">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации, который является учредителем (участником) юридического лица или на территории которого находится муниципальное образование, которое является учредителем (участником) юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:KodRegion" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="tns:NaimRegion">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование субъекта Российской Федерации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="tns:NaimRegion" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:VidZapTip -->
  <xsl:template match="tns:VidZap">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида записи (причины внесения записи в ЕГРЮЛ или ЕГРИП) по справочнику СПВЗ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodSPVZ" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида записи (причины внесения записи в ЕГРЮЛ или ЕГРИП)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimVidZap" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа tns:VidZayavType -->
  <xsl:template match="tns:VidZayav">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код по справочнику СЗОЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:KodSZOYUL" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование по справочнику СЗОЮЛ </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="tns:NaimSZOYUL" />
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
	<xsl:template match="//*[local-name()='FNSZvipULResponse']//*" priority="-1">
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