<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:feulci_res="urn:customs.ru:Information:SQDocuments:FNSEGRULClosedInfResponse:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0">
  <!-- Шаблон для типа FNSEGRULClosedInfResponseType -->
  <xsl:template match="feulci_res:FNSEGRULClosedInfResponse">
    <xsl:param name="w" select="190" />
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
                    <b>Рассылка ФНС закрытых сведений из ЕГРЮЛ органам государственной власти, имеющим право на получение закрытых сведений</b>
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
              <td class="annot graphMain" style="width:50%">Идентификатор документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feulci_res:IDDok" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Идентификатор файла</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feulci_res:IDFile" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Версия формата</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feulci_res:VersForm" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Тип информации</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feulci_res:TipInf" />
              </td>
            </tr>
          </table>
          <xsl:if test="feulci_res:VersProg">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Версия передающей программы</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feulci_res:VersProg" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_DataVyp">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Дата формирования сведений из ЕГРЮЛ в отношении юридического лица</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feulci_res:SvJuL_DataVyp" mode="russian_date" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feulci_res:SvJuL_OGRN" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата присвоения ОГРН</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feulci_res:SvJuL_DataOGRN" mode="russian_date" />
              </td>
            </tr>
          </table>
          <xsl:if test="feulci_res:SvJuL_INN">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feulci_res:SvJuL_INN" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_KPP">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">КПП юридического лица</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feulci_res:SvJuL_KPP" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SprOPF">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Наименование классификатора, по которому введены сведения об организационно-правовой форме: ОКОПФ, КОПФ</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feulci_res:SvJuL_SprOPF" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_KodOPF">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Код по выбранному классификатору</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feulci_res:SvJuL_KodOPF" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_NaimOPF">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Полное наименование организационно-правовой формы</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feulci_res:SvJuL_NaimOPF" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvNaimJuL">
            <div class="title marg-top">Сведения о наименовании юридического лица</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvNaimJuL">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvAdresUL">
            <div class="title marg-top">Сведения об адресе (месте нахождения)</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvAdresUL">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvAdrElPochta">
            <div class="title marg-top">Сведения об адресе электронной почты юридического лица</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvAdrElPochta">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvObrJuL">
            <div class="title marg-top">Сведения о регистрации (образовании) юридического лица</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvObrJuL">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvRegOrg">
            <div class="title marg-top">Сведения о регистрирующем органе по месту нахождения юридического лица</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvRegOrg">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvStatus">
            <div class="title marg-top">Сведения о состоянии (статусе) юридического лица</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Сведения об ограничении доступа к сведениям о состоянии (статусе) юридического лица</td>
                  <td class="graphMain bordered">Код статуса юридического лица по справочнику СЮЛСТ</td>
                  <td class="graphMain bordered">Наименование статуса юридического лица по справочнику СЮЛСТ</td>
                  <td class="graphMain bordered">Срок ликвидации общества с ограниченной ответственностью</td>
                  <td class="graphMain bordered">Сведения о решении о предстоящем исключении юридического лица из ЕГРЮЛ и его публикации</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</td>
                </tr>
                <xsl:for-each select="feulci_res:SvJuL_SvStatus">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvPrekrJuL">
            <div class="title marg-top">Сведения о прекращении юридического лица</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvPrekrJuL">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvTipUstav">
            <div class="title marg-top">Сведения о типовом уставе, на основании которого действует юридическое лицо</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvTipUstav">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvUchetNO">
            <div class="title marg-top">Сведения об учете в налоговом органе</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvUchetNO">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvRegPF">
            <div class="title marg-top">Сведения о регистрации юридического лица в качестве страхователя в территориальном органе ПФР</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvRegPF">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvRegFSS">
            <div class="title marg-top">Сведения о регистрации юридического лица в качестве страхователя в исполнительном органе Фонда социального страхования Российской Федерации</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvRegFSS">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvUstKap">
            <div class="title marg-top">Сведения о размере указанного в учредительных документах коммерческой организации уставного капитала (складочного капитала, уставного фонда, паевого фонда)</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvUstKap">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvPolnom">
            <div class="title marg-top">Сведения о полномочиях нескольких лиц выступать от имени юридического лица</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvPolnom">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvUprOrgs">
            <div class="title marg-top">Сведения о юридическом лице, имеющем право без доверенности действовать от имени юридического лица, в отношении которого формируется выписка</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Сведения об ограничении доступа к сведениям о лице, имеющем право без доверенности действовать от имени юридического лица</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
                  <td class="graphMain bordered">Сведения о наименовании, ОГРН и ИНН юридического лица, являющегося лицом, имеющим право действовать без доверенности</td>
                  <td class="graphMain bordered">Сведения о регистрации иностранного юридического лица в стране происхождения</td>
                  <td class="graphMain bordered">Сведения о недостоверности данных о юридическом лице, имеющем право действовать без доверенности</td>
                  <td class="graphMain bordered">Сведения о наименовании представительства или филиала в Российской Федерации, через которое иностранное ЮЛ осуществляет полномочия управляющей организации</td>
                  <td class="graphMain bordered">Сведения об аккредитации представительства или филиала в Российской Федерации, через которое иностранное юридическое лицо осуществляет полномочия управляющей организации</td>
                  <td class="graphMain bordered">Сведения об адресе управляющей организации в Российской Федерации</td>
                  <td class="graphMain bordered">Сведения о контактном телефоне</td>
                  <td class="graphMain bordered">Сведения о лице, через которое иностранное юридическое лицо осуществляет полномочия управляющей организации</td>
                </tr>
                <xsl:for-each select="feulci_res:SvJuL_SvUprOrgs">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvedDolzhnFL">
            <div class="title marg-top">Сведения о лице, имеющем право без доверенности действовать от имени юридического лица</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Сведения об ограничении доступа к сведениям о лице, имеющем право без доверенности действовать от имени юридического лица</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
                  <td class="graphMain bordered">Сведения о ФИО и (при наличии) ИНН ФЛ</td>
                  <td class="graphMain bordered">Сведения о фамилии, имени, отчестве физического лица по данным ЗАГС</td>
                  <td class="graphMain bordered">Сведения о должности ФЛ</td>
                  <td class="graphMain bordered">Сведения о контактном телефоне ФЛ</td>
                  <td class="graphMain bordered">Сведения о недостоверности данных о лице, имеющем право без доверенности действовать от имени юридического лица</td>
                  <td class="graphMain bordered">Сведения о поле физического лица</td>
                  <td class="graphMain bordered">Сведения о рождении физического лица</td>
                  <td class="graphMain bordered">Сведения о гражданстве физического лица</td>
                  <td class="graphMain bordered">Сведения о документе, удостоверяющем личность физического лица</td>
                  <td class="graphMain bordered">Сведения об адресе места жительства в Российской Федерации (в структуре КЛАДР)</td>
                  <td class="graphMain bordered">Сведения об адресе места жительства в Российской Федерации (в структуре ФИАС)</td>
                  <td class="graphMain bordered">Сведения об адресе места жительства за пределами территории Российской Федерации</td>
                  <td class="graphMain bordered">Сведения о дисквалификации</td>
                </tr>
                <xsl:for-each select="feulci_res:SvJuL_SvedDolzhnFL">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvKorpDog">
            <div class="title marg-top">Сведения о наличии корпоративного договора</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Вид сведений в корпоративном договоре</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</td>
                </tr>
                <xsl:for-each select="feulci_res:SvJuL_SvKorpDog">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvUchredit">
            <div class="title marg-top">Сведения об учредителях (участниках) юридического лица</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvUchredit">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvDolyaOOO">
            <div class="title marg-top">Сведения о доле в уставном капитале общества с ограниченной ответственностью, принадлежащей обществу</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvDolyaOOO">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvDergReesrtAO">
            <div class="title marg-top">Сведения о держателе реестра акционеров акционерного общества</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvDergReesrtAO">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvOKVED">
            <div class="title marg-top">Сведения о видах экономической деятельности по Общероссийскому классификатору видов экономической деятельности</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvOKVED">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvLicenzija">
            <div class="title marg-top">Сведения о лицензиях, выданных ЮЛ</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Серия и номер лицензии</td>
                  <td class="graphMain bordered">Дата лицензии</td>
                  <td class="graphMain bordered">Дата начала действия лицензии</td>
                  <td class="graphMain bordered">Дата окончания действия лицензии</td>
                  <td class="graphMain bordered">Сведения об ограничении доступа к сведениям о лицензии</td>
                  <td class="graphMain bordered">Наименование лицензируемого вида деятельности, на который выдана лицензия</td>
                  <td class="graphMain bordered">Сведения об адресе места осуществления лицензируемого вида деятельности</td>
                  <td class="graphMain bordered">Наименование лицензирующего органа, выдавшего или переоформившего лицензию</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
                  <td class="graphMain bordered">Сведения о приостановлении действия лицензии</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</td>
                </tr>
                <xsl:for-each select="feulci_res:SvJuL_SvLicenzija">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvPodrazd">
            <div class="title marg-top">Сведения о филиалах и представительствах юридического лица</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvPodrazd">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvReorgs">
            <div class="title marg-top">Сведения об участии в реорганизации</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Сведения об ограничении доступа к сведениям об участии юридического лица в реорганизации </td>
                  <td class="graphMain bordered">Код формы реорганизации (статуса) юридического лица по справочнику СЮЛСТ</td>
                  <td class="graphMain bordered">Наименование формы реорганизации (статуса) юридического лица по справочнику СЮЛСТ</td>
                  <td class="graphMain bordered">Сведения о юридических лицах, участвующих в реорганизации</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
                  <td class="graphMain bordered">ГРН и дата внесения записи, которой в ЕГРЮЛ внесены сведения об изменении состава участвующих в реорганизации юридических лиц</td>
                </tr>
                <xsl:for-each select="feulci_res:SvJuL_SvReorgs">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvPredsh">
            <div class="title marg-top">Сведения о правопредшественнике</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Основной государственный регистрационный номер юридического лица</td>
                  <td class="graphMain bordered">ИНН юридического лица</td>
                  <td class="graphMain bordered">Полное наименование юридического лица</td>
                  <td class="graphMain bordered">Сведения об ограничении доступа к сведениям о правопредшественнике юридического лица</td>
                  <td class="graphMain bordered">Сведения о ЮЛ, путем реорганизации которого был создан правопредшественник при реорганизации в форме выделения или разделения с одновременным присоединением или слиянием</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</td>
                </tr>
                <xsl:for-each select="feulci_res:SvJuL_SvPredsh">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvKFXPredsh">
            <div class="title marg-top">Сведения о крестьянском (фермерском) хозяйстве, на базе имущества которого создано юридическое лицо</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Сведения о ФИО и (при наличии) ИНН главы КФХ</td>
                  <td class="graphMain bordered">ОГРНИП крестьянского (фермерского) хозяйства</td>
                </tr>
                <xsl:for-each select="feulci_res:SvJuL_SvKFXPredsh">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvPreemn">
            <div class="title marg-top">Сведения о правопреемнике</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Сведения об ограничении доступа к сведениям о правопреемнике юридического лица</td>
                  <td class="graphMain bordered">Основной государственный регистрационный номер юридического лица</td>
                  <td class="graphMain bordered">ИНН юридического лица</td>
                  <td class="graphMain bordered">Полное наименование юридического лица</td>
                  <td class="graphMain bordered">Сведения о юридическом лица, которое было создано в форме слияния с участием правопреемника, или к которому присоединился правопреемник при реорганизации в форме выделения или разделения с одновременным присоединением или слиянием</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
                  <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</td>
                </tr>
                <xsl:for-each select="feulci_res:SvJuL_SvPreemn">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="feulci_res:SvJuL_SvKFXPreemn">
            <div class="title marg-top">Сведения о крестьянском (фермерском) хозяйстве, которые внесены в ЕГРИП в связи с приведением правового статуса крестьянского (фермерского) хозяйства в соответствие с нормами части первой Гражданского кодекса Российской Федерации</div>
            <div>
              <xsl:apply-templates select="feulci_res:SvJuL_SvKFXPreemn">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <div class="title marg-top">Сведения о записях, внесенных в ЕГРЮЛ</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Системный идентификатор записи</td>
                <td class="graphMain bordered">Государственный регистрационный номер записи</td>
                <td class="graphMain bordered">Дата внесения записи в ЕГРЮЛ</td>
                <td class="graphMain bordered">Сведения об ограничении доступа к сведениям о данной записи </td>
                <td class="graphMain bordered">Код вида записи (причины внесения записи в ЕГРЮЛ) по справочнику СПВЗ</td>
                <td class="graphMain bordered">Наименование вида записи (причины внесения записи в ЕГРЮЛ или ЕГРИП)</td>
                <td class="graphMain bordered">Код органа по справочнику СОУН</td>
                <td class="graphMain bordered">Наименование регистрирующего (налогового) органа</td>
                <td class="graphMain bordered">Сведения о заявителе</td>
                <td class="graphMain bordered">Сведения о документах, представленных при внесении записи в ЕГРЮЛ</td>
                <td class="graphMain bordered">Сведения о свидетельстве, подтверждающем факт внесения записи в ЕГРЮЛ</td>
                <td class="graphMain bordered">ГРН и дата записи, в которую внесены исправления</td>
                <td class="graphMain bordered">ГРН и дата записи, которая признана недействительной</td>
                <td class="graphMain bordered">Сведения о статусе записи</td>
              </tr>
              <xsl:for-each select="feulci_res:SvJuL_SvZapEGRUL">
                <xsl:apply-templates select=".">
                  <xsl:with-param name="wdth" select="$w" />
                </xsl:apply-templates>
              </xsl:for-each>
            </tbody>
          </table>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdrFIASEGRULType -->
  <xsl:template match="feulci_res:AdrMNFIAS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:IdNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Уникальный идентификатор адресного объекта в ГАР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:IdNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Субъект Российской Федерации (код)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Region" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:MunicipRayon">
        <div class="title marg-top">Муниципальный район/ городской округ/ внутригородская территория города федерального значения/ муниципальный округ</div>
        <div>
          <xsl:apply-templates select="feulci_res:MunicipRayon">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GorodSelPoselen">
        <div class="title marg-top">Городское поселение / сельское поселение / межселенная территория в составе муниципального района / внутригородской район городского округа</div>
        <div>
          <xsl:apply-templates select="feulci_res:GorodSelPoselen">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaselenPunkt">
        <div class="title marg-top">Населенный пункт (город, деревня, село и прочее)</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaselenPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:ElPlanStruktur">
        <div class="title marg-top">Элемент планировочной структуры</div>
        <div>
          <xsl:apply-templates select="feulci_res:ElPlanStruktur">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:ElUlDorSeti">
        <div class="title marg-top">Элемент улично-дорожной сети</div>
        <div>
          <xsl:apply-templates select="feulci_res:ElUlDorSeti">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Zdanie">
        <div class="title marg-top">Здание / сооружение</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Тип элемента</td>
              <td class="graphMain bordered">Наименование элемента</td>
            </tr>
            <xsl:for-each select="feulci_res:Zdanie">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:PomeschZdaniya">
        <div class="title marg-top">Помещение в пределах здания, сооружения</div>
        <div>
          <xsl:apply-templates select="feulci_res:PomeschZdaniya">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:PomeschKvartiry">
        <div class="title marg-top">Помещение в пределах квартиры</div>
        <div>
          <xsl:apply-templates select="feulci_res:PomeschKvartiry">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdresINType -->
  <xsl:template match="feulci_res:AdrMNIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OKSM" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimStran" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:AdrIn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:AdrIn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdrRFEGRULType -->
  <xsl:template match="feulci_res:AdrMNRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:KodAdrKladr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код адреса по КЛАДР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:KodAdrKladr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Dom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дом (владение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Dom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Korpus">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Корпус (строение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Korpus" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Kvart">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Квартира (офис и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Kvart" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Region">
        <div class="title marg-top">Субъект Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feulci_res:Region">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Raion">
        <div class="title marg-top">Район (улус и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Raion">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Gorod">
        <div class="title marg-top">Город (волость и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Gorod">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaselPunkt">
        <div class="title marg-top">Населенный пункт (село и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaselPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Ulica">
        <div class="title marg-top">Улица (проспект, переулок и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Ulica">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdrFIASEGRULType -->
  <xsl:template match="feulci_res:AdrMZhFIAS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:IdNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Уникальный идентификатор адресного объекта в ГАР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:IdNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Субъект Российской Федерации (код)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Region" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:MunicipRayon">
        <div class="title marg-top">Муниципальный район/ городской округ/ внутригородская территория города федерального значения/ муниципальный округ</div>
        <div>
          <xsl:apply-templates select="feulci_res:MunicipRayon">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GorodSelPoselen">
        <div class="title marg-top">Городское поселение / сельское поселение / межселенная территория в составе муниципального района / внутригородской район городского округа</div>
        <div>
          <xsl:apply-templates select="feulci_res:GorodSelPoselen">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaselenPunkt">
        <div class="title marg-top">Населенный пункт (город, деревня, село и прочее)</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaselenPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:ElPlanStruktur">
        <div class="title marg-top">Элемент планировочной структуры</div>
        <div>
          <xsl:apply-templates select="feulci_res:ElPlanStruktur">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:ElUlDorSeti">
        <div class="title marg-top">Элемент улично-дорожной сети</div>
        <div>
          <xsl:apply-templates select="feulci_res:ElUlDorSeti">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Zdanie">
        <div class="title marg-top">Здание / сооружение</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Тип элемента</td>
              <td class="graphMain bordered">Наименование элемента</td>
            </tr>
            <xsl:for-each select="feulci_res:Zdanie">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:PomeschZdaniya">
        <div class="title marg-top">Помещение в пределах здания, сооружения</div>
        <div>
          <xsl:apply-templates select="feulci_res:PomeschZdaniya">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:PomeschKvartiry">
        <div class="title marg-top">Помещение в пределах квартиры</div>
        <div>
          <xsl:apply-templates select="feulci_res:PomeschKvartiry">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdresINType -->
  <xsl:template match="feulci_res:AdrMZhIN">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OKSM" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimStran" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:AdrIn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:AdrIn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdresINType -->
  <xsl:template match="feulci_res:AdrMZhIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OKSM" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimStran" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:AdrIn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:AdrIn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdresINType -->
  <xsl:template match="feulci_res:AdresMZhIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OKSM" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimStran" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:AdrIn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:AdrIn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdrRFEGRULType -->
  <xsl:template match="feulci_res:AdresMZhRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:KodAdrKladr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код адреса по КЛАДР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:KodAdrKladr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Dom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дом (владение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Dom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Korpus">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Корпус (строение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Korpus" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Kvart">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Квартира (офис и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Kvart" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Region">
        <div class="title marg-top">Субъект Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feulci_res:Region">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Raion">
        <div class="title marg-top">Район (улус и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Raion">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Gorod">
        <div class="title marg-top">Город (волость и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Gorod">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaselPunkt">
        <div class="title marg-top">Населенный пункт (село и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaselPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Ulica">
        <div class="title marg-top">Улица (проспект, переулок и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Ulica">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdrRFEGRULType -->
  <xsl:template match="feulci_res:AdresRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:KodAdrKladr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код адреса по КЛАДР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:KodAdrKladr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Dom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дом (владение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Dom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Korpus">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Корпус (строение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Korpus" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Kvart">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Квартира (офис и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Kvart" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Region">
        <div class="title marg-top">Субъект Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feulci_res:Region">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Raion">
        <div class="title marg-top">Район (улус и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Raion">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Gorod">
        <div class="title marg-top">Город (волость и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Gorod">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaselPunkt">
        <div class="title marg-top">Населенный пункт (село и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaselPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Ulica">
        <div class="title marg-top">Улица (проспект, переулок и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Ulica">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvJulEGRULType -->
  <xsl:template match="feulci_res:DergReesrtAO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:OGRN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер (ОГРН) юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:OGRN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimJuLPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:FractionType -->
  <xsl:template match="feulci_res:DoljaRub">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Числитель</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Chislit" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Знаменатель</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Znamenat" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:DoljaUstKapEGRULType -->
  <xsl:template match="feulci_res:DoljaUstKap">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номинальная стоимость доли в рублях</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NominStoim" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:DoljaRub">
        <div class="title marg-top">Доля рубля в виде простой дроби в номинальной стоимости доли</div>
        <div>
          <xsl:apply-templates select="feulci_res:DoljaRub">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Prosent">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Размер доли в процентах</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Prosent" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:DrobDes">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Размер доли в десятичных дробях</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:DrobDes" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:DrobProst">
        <div class="title marg-top">Размер доли в простых дробях</div>
        <div>
          <xsl:apply-templates select="feulci_res:DrobProst">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:FractionType -->
  <xsl:template match="feulci_res:DrobProst">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Числитель</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Chislit" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Знаменатель</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Znamenat" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimPType -->
  <xsl:template match="feulci_res:ElPlanStruktur">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimPType -->
  <xsl:template match="feulci_res:ElUlDorSeti">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvFIOZAGSType -->
  <xsl:template match="feulci_res:FIONotarius">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:MiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:MiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:FLFIOType -->
  <xsl:template match="feulci_res:FLFIO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:MiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:MiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:INNFL">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН ФЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INNFL" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimPType -->
  <xsl:template match="feulci_res:Gorod">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:VidNaimKodType -->
  <xsl:template match="feulci_res:GorodSelPoselen">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вид (код) элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:VidKod" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:GrnDataType -->
  <xsl:template match="feulci_res:GrnData">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Grn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи ЕГРЮЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Grn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:RecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:GrnDataType -->
  <xsl:template match="feulci_res:GrnDataIspr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:Grn" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:RecordDate" mode="russian_date" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон с дублирующимся match закомментирован -->
  <!--
<xsl:template match="feulci_res:GrnDataIspr">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><tr><td class="graphMain bordered"><xsl:apply-templates select="feulci_res:Id" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:apply-templates select="feulci_res:Grn" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:apply-templates select="feulci_res:RecordDate" mode="russian_date" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></div></xsl:template>
-->
  <!-- Шаблон с дублирующимся match закомментирован -->
  <!--
<xsl:template match="feulci_res:GrnDataIspr">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><xsl:if test="feulci_res:Grn" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи ЕГРЮЛ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="feulci_res:Grn" /></td></tr></table></xsl:if><table><tr><td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="feulci_res:RecordDate" mode="russian_date" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table></div></xsl:template>
-->
  <!-- Шаблон для типа feulci_res:IdGrnDataType -->
  <xsl:template match="feulci_res:GrnDataIsprPred">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Системный идентификатор записи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Id" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:Grn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи ЕГРЮЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Grn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:RecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:IdGrnDataType -->
  <xsl:template match="feulci_res:GrnDataNed">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Системный идентификатор записи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Id" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:Grn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи ЕГРЮЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Grn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:RecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:IdGrnDataType -->
  <xsl:template match="feulci_res:GrnDataNedPred">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Системный идентификатор записи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Id" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:Grn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи ЕГРЮЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Grn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:RecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:GrnDataType -->
  <xsl:template match="feulci_res:GrnDataPerv">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Grn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи ЕГРЮЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Grn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:RecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:GrnDataType -->
  <xsl:template match="feulci_res:GrnDataSvidNed">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Grn">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи ЕГРЮЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Grn" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:RecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:InPrDogInvTovType -->
  <xsl:template match="feulci_res:InPrDogInvTov">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:FIONotarius">
        <div class="title marg-top">Фамилия, имя, отчество нотариуса, удостоверившего договор</div>
        <div>
          <xsl:apply-templates select="feulci_res:FIONotarius">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование договора</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimDog">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер договора в реестре нотариальных действий</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NomerDog" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата нотариального удостоверения договора</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Date" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:LicoUprNaslType -->
  <xsl:template match="feulci_res:LicoUprNasl">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:OGRNIP" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataOtkrNasl" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvFl">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvPolFl">
            <xsl:apply-templates select="feulci_res:SvPolFl">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvRozhdFL">
            <xsl:apply-templates select="feulci_res:SvRozhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvGrazhdFL">
            <xsl:apply-templates select="feulci_res:SvGrazhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:UdLichnFL">
            <xsl:apply-templates select="feulci_res:UdLichnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdresMZhRF">
            <xsl:apply-templates select="feulci_res:AdresMZhRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMZhIn">
            <xsl:apply-templates select="feulci_res:AdrMZhIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:VidNaimKodType -->
  <xsl:template match="feulci_res:MunicipRayon">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вид (код) элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:VidKod" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvJulEGRULType -->
  <xsl:template match="feulci_res:NaimINNDovUpr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:OGRN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер (ОГРН) юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:OGRN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimJuLPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvJulEGRULType -->
  <xsl:template match="feulci_res:NaimINNUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:OGRN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер (ОГРН) юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:OGRN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimJuLPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimP100Type -->
  <xsl:template match="feulci_res:NaselPunkt">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Tip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип элемента</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Tip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimPType -->
  <xsl:template match="feulci_res:NaselenPunkt">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:OgrDosSvType -->
  <xsl:template match="feulci_res:OgrDosSv">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Признак ограничений доступа к сведениям</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OgrDosSv" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения
                    </div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimPType -->
  <xsl:template match="feulci_res:PomeschKvartiry">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimPType -->
  <xsl:template match="feulci_res:PomeschZdaniya">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:PredInULType -->
  <xsl:template match="feulci_res:PredInUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:GrnDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvFL">
        <div class="title marg-top">Сведения о ФИО и (при наличии) ИНН ФЛ</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvNomTel">
        <div class="title marg-top">Сведения о контактном телефоне ФЛ</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNomTel">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvRozhdFL">
        <div class="title marg-top">Сведения о рождении физического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvRozhdFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:UdLichnFL">
        <div class="title marg-top">Сведения о документе, удостоверяющем личность</div>
        <div>
          <xsl:apply-templates select="feulci_res:UdLichnFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:AdresMZhRF">
        <div class="title marg-top">Сведения об адресе места жительства в Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feulci_res:AdresMZhRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:AdresMZhIn">
        <div class="title marg-top">Сведения об адресе места жительства за пределами территории Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feulci_res:AdresMZhIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimPType -->
  <xsl:template match="feulci_res:Raion">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdrElement30Type -->
  <xsl:template match="feulci_res:Region">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Tip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип элемента</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Tip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:ReshSudType -->
  <xsl:template match="feulci_res:ReshSud">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование суда, которым принято решение</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimSud">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Nomer" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Data" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:ReshSudType -->
  <xsl:template match="feulci_res:ReshSudNedAdr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование суда, которым принято решение</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimSud">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Nomer" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Data" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:ReshSudType -->
  <xsl:template match="feulci_res:ReshSudNedDanDolzhnFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование суда, которым принято решение</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimSud">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Nomer" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Data" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:ReshSudType -->
  <xsl:template match="feulci_res:ReshSudNedDanUchr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование суда, которым принято решение</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimSud">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Nomer" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Data" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:ReshSudType -->
  <xsl:template match="feulci_res:ReshSudNedDanUprOrg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование суда, которым принято решение</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimSud">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Nomer" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Data" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:FractionType -->
  <xsl:template match="feulci_res:RubFraction">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Числитель</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Chislit" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Знаменатель</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Znamenat" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdrRFEGRULType -->
  <xsl:template match="feulci_res:SvAdrRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:KodAdrKladr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код адреса по КЛАДР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:KodAdrKladr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Dom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дом (владение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Dom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Korpus">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Корпус (строение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Korpus" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Kvart">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Квартира (офис и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Kvart" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Region">
        <div class="title marg-top">Субъект Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feulci_res:Region">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Raion">
        <div class="title marg-top">Район (улус и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Raion">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Gorod">
        <div class="title marg-top">Город (волость и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Gorod">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaselPunkt">
        <div class="title marg-top">Населенный пункт (село и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaselPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Ulica">
        <div class="title marg-top">Улица (проспект, переулок и т.п.)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Ulica">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:AdrFIASEGRULType -->
  <xsl:template match="feulci_res:SvAdrULFIAS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:IdNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Уникальный идентификатор адресного объекта в ГАР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:IdNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Субъект Российской Федерации (код)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Region" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:MunicipRayon">
        <div class="title marg-top">Муниципальный район/ городской округ/ внутригородская территория города федерального значения/ муниципальный округ</div>
        <div>
          <xsl:apply-templates select="feulci_res:MunicipRayon">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GorodSelPoselen">
        <div class="title marg-top">Городское поселение / сельское поселение / межселенная территория в составе муниципального района / внутригородской район городского округа</div>
        <div>
          <xsl:apply-templates select="feulci_res:GorodSelPoselen">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaselenPunkt">
        <div class="title marg-top">Населенный пункт (город, деревня, село и прочее)</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaselenPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:ElPlanStruktur">
        <div class="title marg-top">Элемент планировочной структуры</div>
        <div>
          <xsl:apply-templates select="feulci_res:ElPlanStruktur">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:ElUlDorSeti">
        <div class="title marg-top">Элемент улично-дорожной сети</div>
        <div>
          <xsl:apply-templates select="feulci_res:ElUlDorSeti">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Zdanie">
        <div class="title marg-top">Здание / сооружение</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Тип элемента</td>
              <td class="graphMain bordered">Наименование элемента</td>
            </tr>
            <xsl:for-each select="feulci_res:Zdanie">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:PomeschZdaniya">
        <div class="title marg-top">Помещение в пределах здания, сооружения</div>
        <div>
          <xsl:apply-templates select="feulci_res:PomeschZdaniya">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:PomeschKvartiry">
        <div class="title marg-top">Помещение в пределах квартиры</div>
        <div>
          <xsl:apply-templates select="feulci_res:PomeschKvartiry">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvAkRAFPType -->
  <xsl:template match="feulci_res:SvAkRAFP">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер записи об аккредитации в РАФП (НЗА)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NomerRAFP" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvDiskvType -->
  <xsl:template match="feulci_res:SvDiskv">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataNachDiskv" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataOkonchDiskv" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataResh" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNotUdDogZalType -->
  <xsl:template match="feulci_res:SvDogUpravZal">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:SvNotary">
        <div class="title marg-top">ФИО и (при наличии) ИНН нотариуса, удостоверившего договор залога</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNotary">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер договора залога</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Nomer" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата договора залога</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Data" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvDolyaOOOType -->
  <xsl:template match="feulci_res:SvDolyaOOO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номинальная стоимость доли в рублях</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NominStoim" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:DoljaRub">
        <div class="title marg-top">Доля рубля в виде простой дроби в номинальной стоимости доли</div>
        <div>
          <xsl:apply-templates select="feulci_res:DoljaRub">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Prosent">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Размер доли в процентах</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Prosent" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:DrobDes">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Размер доли в десятичных дробях</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:DrobDes" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:DrobProst">
        <div class="title marg-top">Размер доли в простых дробях</div>
        <div>
          <xsl:apply-templates select="feulci_res:DrobProst">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvObrem">
        <div class="title marg-top">Сведения об обременении доли участника</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Вид обременения</td>
              <td class="graphMain bordered">Срок обременения или порядок определения срока</td>
              <td class="graphMain bordered">Сведения о решении судебного органа, по которому на долю учредителя (участника) наложено обременение</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</td>
              <td class="graphMain bordered">Сведения о залогодержателе - ФЛ</td>
              <td class="graphMain bordered">Сведения о залогодержателе - ЮЛ</td>
            </tr>
            <xsl:for-each select="feulci_res:SvObrem">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:SvUpravZal">
        <div class="title marg-top">Сведения об управлении залогом доли принадлежащей обществу</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений об управлении залогом доли участника</td>
              <td class="graphMain bordered">Сведения о нотариальном удостоверении договора залога, в отношении которого введено управление</td>
              <td class="graphMain bordered">Сведения о договоре управления залогом</td>
              <td class="graphMain bordered">Сведения об управляющем залогом - индивидуальном предпринимателе</td>
              <td class="graphMain bordered">Сведения об управляющем залогом - российском или иностранном юридическом лице</td>
            </tr>
            <xsl:for-each select="feulci_res:SvUpravZal">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvDolzhnType -->
  <xsl:template match="feulci_res:SvDolzhn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:OGRNIP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер индивидуального предпринимателя - управляющего юридическим лицом</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:OGRNIP" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вид должностного лица по справочнику СКФЛЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:VidDolzhn" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида должностного лица по справочнику СКФЛЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimVidDolzhn" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование должности</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimDolzhn" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvDovUprFLType -->
  <xsl:template match="feulci_res:SvDovUprFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:OGRNIP" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvFl">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvPolFL">
            <xsl:apply-templates select="feulci_res:SvPolFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvRozhdFL">
            <xsl:apply-templates select="feulci_res:SvRozhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvGrazhdFL">
            <xsl:apply-templates select="feulci_res:SvGrazhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:UdLichnFL">
            <xsl:apply-templates select="feulci_res:UdLichnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdresMZhRF">
            <xsl:apply-templates select="feulci_res:AdresMZhRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMZhIn">
            <xsl:apply-templates select="feulci_res:AdrMZhIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvDovUprULType -->
  <xsl:template match="feulci_res:SvDovUprUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataOtkrNasl" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimINNDovUpr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNaimULPolnIn">
            <xsl:apply-templates select="feulci_res:SvNaimULPolnIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvRegIn">
            <xsl:apply-templates select="feulci_res:SvRegIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvJulEGRULType -->
  <xsl:template match="feulci_res:SvDovYprULRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:OGRN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:INN" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:NaimJuLPoln">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvFIOZAGSType -->
  <xsl:template match="feulci_res:SvFIOZAGS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:MiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:MiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvFLZayzvitType -->
  <xsl:template match="feulci_res:SvFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:FLFIO">
        <div class="title marg-top">Сведения о фамилии, имени, отчестве и ИНН физического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:FLFIO">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvRozhdFL">
        <div class="title marg-top">Сведения о рождении физического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvRozhdFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:UdLichnFL">
        <div class="title marg-top">Сведения о документе, удостоверяющем личность физического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:UdLichnFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:AdresMZhRF">
        <div class="title marg-top">Сведения об адресе места жительства в Российской Федерации (в структуре КЛАДР)</div>
        <div>
          <xsl:apply-templates select="feulci_res:AdresMZhRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:AdrMZhIn">
        <div class="title marg-top">Сведения об адресе места жительства за пределами территории Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feulci_res:AdrMZhIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон с дублирующимся match закомментирован -->
  <!--
<xsl:template match="feulci_res:SvFL">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><xsl:if test="feulci_res:Name" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Фамилия</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="feulci_res:Name" /></td></tr></table></xsl:if><xsl:if test="feulci_res:Surname" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Имя</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="feulci_res:Surname" /></td></tr></table></xsl:if><xsl:if test="feulci_res:MiddleName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Отчество</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="feulci_res:MiddleName" /></td></tr></table></xsl:if><xsl:if test="feulci_res:INNFL" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">ИНН ФЛ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="feulci_res:INNFL" /></td></tr></table></xsl:if><xsl:if test="feulci_res:GrnData" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div><div><xsl:apply-templates select="feulci_res:GrnData"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="feulci_res:GrnDataIspr" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div><div><xsl:apply-templates select="feulci_res:GrnDataIspr"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if></div></xsl:template>
-->
  <!-- Шаблон для типа feulci_res:SvFLOsushhPrType -->
  <xsl:template match="feulci_res:SvFLOsushhPr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvRozhdFL">
            <xsl:apply-templates select="feulci_res:SvRozhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:UdLichnFL">
            <xsl:apply-templates select="feulci_res:UdLichnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdresMZhRF">
            <xsl:apply-templates select="feulci_res:AdresMZhRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMZhIN">
            <xsl:apply-templates select="feulci_res:AdrMZhIN">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvFilialType -->
  <xsl:template match="feulci_res:SvFilial">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNaim">
            <xsl:apply-templates select="feulci_res:SvNaim">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMNRF">
            <xsl:apply-templates select="feulci_res:AdrMNRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMNFIAS">
            <xsl:apply-templates select="feulci_res:AdrMNFIAS">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMNIn">
            <xsl:apply-templates select="feulci_res:AdrMNIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUchetNoFilial">
            <xsl:apply-templates select="feulci_res:SvUchetNoFilial">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvFlEGRULType -->
  <xsl:template match="feulci_res:SvFl">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:MiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:MiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:INNFL">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН ФЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INNFL" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvGrazhdType -->
  <xsl:template match="feulci_res:SvGrazhdFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида гражданства физического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodGrazhd" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:OKSM">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны гражданства иностранного гражданина</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:OKSM" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:NaimStran">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование страны по справочнику ОКСМ, гражданином которой является физическое лицо</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:NaimStran" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvIsklUL -->
  <xsl:template match="feulci_res:SvIsklUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата решения о предстоящем исключении недействующего ЮЛ из ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:DataResh" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер решения о предстоящем исключении недействующего ЮЛ из ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NomerResh" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата публикации решения о предстоящем исключении недействующего ЮЛ из ЕГРЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:DataPublic" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:JornalNomer">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер журнала, в котором опубликовано решение</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:JornalNomer" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvAdrElPochtaType -->
  <xsl:template match="feulci_res:SvJuL_SvAdrElPochta">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Адрес электронной почты</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:E-mail" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvAdresULType -->
  <xsl:template match="feulci_res:SvJuL_SvAdresUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:SvMNUL">
        <div class="title marg-top">Сведения о месте нахождения юридического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvMNUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvAdrULFIAS">
        <div class="title marg-top">Сведения об адресе юридического лица (в структуре ФИАС)</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvAdrULFIAS">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:AdresRF">
        <div class="title marg-top">Сведения об адресе юридического лица (в структуре КЛАДР)</div>
        <div>
          <xsl:apply-templates select="feulci_res:AdresRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvNedAdresUL">
        <div class="title marg-top">Сведения о недостоверности адреса</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Признак недостоверности адреса (1 - связь с юридическим лицом по указанному в ЕГРЮЛ адресу отсутствует; 2 - адрес, указанный юридическим лицом при государственной регистрации, не существует; 3 - сведения об адресе являются недостоверными на основании решения суда)</td>
              <td class="graphMain bordered">Текст о недостоверности сведений, выводимый в выписке в строке с наименованием «Дополнительные сведения»</td>
              <td class="graphMain bordered">Сведения о решении суда, на основании которого адрес признан недостоверным</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</td>
            </tr>
            <xsl:for-each select="feulci_res:SvNedAdresUL">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:SvReshIzmMN">
        <div class="title marg-top">Сведения о принятии юридическим лицом решения об изменении места нахождения</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvReshIzmMN">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvDergReesrtAOType -->
  <xsl:template match="feulci_res:SvJuL_SvDergReesrtAO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:OgrDosSv">
        <div class="title marg-top">Сведения об ограничении доступа к сведениям о держателе реестра акционеров акционерного общества</div>
        <div>
          <xsl:apply-templates select="feulci_res:OgrDosSv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:DergReesrtAO">
        <div class="title marg-top">Наименование и (при наличии) ОГРН и ИНН держателе реестра акционеров акционерного общества</div>
        <div>
          <xsl:apply-templates select="feulci_res:DergReesrtAO">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvKFXPredshType -->
  <xsl:template match="feulci_res:SvJuL_SvKFXPredsh">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:OGRNIP" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvKFXPreemnType -->
  <xsl:template match="feulci_res:SvJuL_SvKFXPreemn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:SvFL">
        <div class="title marg-top">Сведения о ФИО и (при наличии) ИНН главы КФХ</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ОГРНИП крестьянского (фермерского) хозяйства</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OGRNIP" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvKorpDogType -->
  <xsl:template match="feulci_res:SvJuL_SvKorpDog">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:VidSvedKorpDog" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnData">
            <xsl:apply-templates select="feulci_res:GrnData">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvLicenzijaType -->
  <xsl:template match="feulci_res:SvJuL_SvLicenzija">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SerNomLic" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataLic" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataNachLic" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataOkonchLic" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:NaimLicVidDejat">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:MestoDejjstLic">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:LicOrgVydLic">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvPriostLic">
            <xsl:apply-templates select="feulci_res:SvPriostLic">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNaimJuLType -->
  <xsl:template match="feulci_res:SvJuL_SvNaimJuL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица на русском языке</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimJuLPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:NaimJuLSokr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Сокращенное наименование юридического лица на русском языке</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:NaimJuLSokr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:SvNaimJuLSokr">
        <div class="title marg-top">Сведения о сокращенном наименовании юридического лица на русском языке</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNaimJuLSokr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvNaimJuLKodOkin">
        <div class="title marg-top">Сведения о наличии у юридического лица наименования на языках народов Российской Федерации и (или) на иностранных языках</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Код языка по классификатору ОКИН</td>
              <td class="graphMain bordered">Наименование языка по классификатору ОКИН</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</td>
            </tr>
            <xsl:for-each select="feulci_res:SvNaimJuLKodOkin">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:SvNaimJuLPolnIn">
        <div class="title marg-top">Сведения о полном наименовании юридического лица на английском языке</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNaimJuLPolnIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvNaimJuLSokrIn">
        <div class="title marg-top">Сведения о сокращенном наименовании юридического лица на английском языке</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNaimJuLSokrIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvOKVEDType -->
  <xsl:template match="feulci_res:SvJuL_SvOKVED">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:SvOKVEDOsn">
        <div class="title marg-top">Сведения об основном виде деятельности</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvOKVEDOsn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvOKVEDDop">
        <div class="title marg-top">Сведения о дополнительном виде деятельности</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Код по Общероссийскому классификатору видов экономической деятельности</td>
              <td class="graphMain bordered">Наименование вида деятельности по Общероссийскому классификатору видов экономической деятельности</td>
              <td class="graphMain bordered">Признак версии Общероссийского классификатора видов экономической деятельности</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</td>
            </tr>
            <xsl:for-each select="feulci_res:SvOKVEDDop">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvObrJuLType -->
  <xsl:template match="feulci_res:SvJuL_SvObrJuL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:StatusMKF">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Сведения о том, что юридическое лицо является международной компанией или международным фондом</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:StatusMKF" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OGRN" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата присвоения ОГРН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:DataOgrn" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:RegNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регистрационный номер, присвоенный российскому юридическому лицу</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:RegNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:DataReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата регистрации юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:DataReg" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:NaimRO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование органа, зарегистрировавшего юридическое лицо</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:NaimRO" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код способа образования по справочнику СЮЛНД</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodSpObrJuL" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:NaimSpObrJuL">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование способа образования юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:NaimSpObrJuL" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:SvRegInUL">
        <div class="title marg-top">Сведения о регистрации иностранного юридического лица до принятия решения о редомициляции (об изменении его личного закона)</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvRegInUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvPodrazdType -->
  <xsl:template match="feulci_res:SvJuL_SvPodrazd">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:SvFilial">
        <div class="title marg-top">Сведения о филиалах юридического лица</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Сведения об ограничении доступа к сведениям о филиале/представительстве юридического лица</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о наименовании филиала/представительстве</td>
              <td class="graphMain bordered">Адрес (место расположения) на территории Российской Федерации (в структуре КЛАДР)</td>
              <td class="graphMain bordered">Адрес (место расположения) на территории Российской Федерации (в структуре ФИАС)</td>
              <td class="graphMain bordered">Адрес (место расположения) за пределами территории Российской Федерации</td>
              <td class="graphMain bordered">Сведения об учете в налоговом органе по месту нахождения филиала/представительства</td>
            </tr>
            <xsl:for-each select="feulci_res:SvFilial">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:SvPredstav">
        <div class="title marg-top">Сведения о представительствах юридического лица</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Сведения об ограничении доступа к сведениям о филиале/представительстве юридического лица</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о наименовании филиала/представительстве</td>
              <td class="graphMain bordered">Адрес (место расположения) на территории Российской Федерации (в структуре КЛАДР)</td>
              <td class="graphMain bordered">Адрес (место расположения) на территории Российской Федерации (в структуре ФИАС)</td>
              <td class="graphMain bordered">Адрес (место расположения) за пределами территории Российской Федерации</td>
              <td class="graphMain bordered">Сведения об учете в налоговом органе по месту нахождения филиала/представительства</td>
            </tr>
            <xsl:for-each select="feulci_res:SvPredstav">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvPolnomType -->
  <xsl:template match="feulci_res:SvJuL_SvPolnom">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вид полномочий</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:VidPolnom" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvPredshType -->
  <xsl:template match="feulci_res:SvJuL_SvPredsh">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:OGRN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:INN" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:NaimULPoln">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUlSlojnReorg">
            <xsl:apply-templates select="feulci_res:SvUlSlojnReorg">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvPreemnType -->
  <xsl:template match="feulci_res:SvJuL_SvPreemn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:OGRN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:INN" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:NaimULPoln">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUlSlojnReorg">
            <xsl:apply-templates select="feulci_res:SvUlSlojnReorg">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvPrekrJuLType -->
  <xsl:template match="feulci_res:SvJuL_SvPrekrJuL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата прекращения юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:DataPrekrJuL" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код способа прекращения по справочнику СЮЛПД</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodSpPrekrJuL" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование способа прекращения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimSpPrekrJuL" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа по справочнику СОУН, внесшем запись о прекращении</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodNO" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование регистрирующего (налогового) органа, внесшего запись о прекращении</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimNO" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvRegFSSType -->
  <xsl:template match="feulci_res:SvJuL_SvRegFSS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:RegNomFSS">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регистрационный номер в исполнительном органе Фонда социального страхования Российской Федерации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:RegNomFSS" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:DataReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата регистрации юридического лица в качестве страхователя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:DataReg" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код ФСС по справочнику СТОФСС</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodFSS" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование ФСС</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimFSS" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvRegOrgType -->
  <xsl:template match="feulci_res:SvJuL_SvRegOrg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа по справочнику СОУН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodNO" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование регистрирующего (налогового) органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimNO" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:AdrRO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес регистрирующего органа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:AdrRO" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvRegPFType -->
  <xsl:template match="feulci_res:SvJuL_SvRegPF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер в территориальном органе Пенсионного фонда Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:RegNomPF" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата регистрации юридического лица в качестве страхователя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:DataReg" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код ПФР по справочнику СТОПФ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodPF" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование ПФР</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimPF" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvReorgsType -->
  <xsl:template match="feulci_res:SvJuL_SvReorgs">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:KodStatusUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimStatusUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvReorgUl">
            <xsl:apply-templates select="feulci_res:SvReorgUl">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvStatusType -->
  <xsl:template match="feulci_res:SvJuL_SvStatus">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:KodStatusUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimStatusUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SrokLikvOOO" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvIsklUL">
            <xsl:apply-templates select="feulci_res:SvIsklUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvTipUstavType -->
  <xsl:template match="feulci_res:SvJuL_SvTipUstav">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер типового устава</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NomTipUstav" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUchetNOType -->
  <xsl:template match="feulci_res:SvJuL_SvUchetNO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:INN" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">КПП юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KPP" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата постановки на учет в налоговом органе</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:DataPostUch" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код налогового органа по справочнику СОУН, в котором юридическое лицо состоит (для юридических лиц, прекративших деятельность - состояло) на учете</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodNO" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование налогового органа, в котором юридическое лицо состоит (для юридических лиц, прекративших деятельность - состояло) на учете</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimNO" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUchreditType -->
  <xsl:template match="feulci_res:SvJuL_SvUchredit">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:UchrJuLRos">
        <div class="title marg-top">Сведения об учредителе (участнике) - российском юридическом лице</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Сведения об ограничении доступа к сведениям об учредителе (участнике)</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о наименовании и (при наличии) ОГРН и ИНН ЮЛ</td>
              <td class="graphMain bordered">Сведения о регистрации учредителя (участника) до 01.07.2002 г</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике)</td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения о предусмотренном корпоративным договором объеме правомочий участника хозяйственного общества (количество голосов, приходящихся на долю участника хозяйственного общества непропорционально размеру этой доли)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
              <td class="graphMain bordered">Сведения об управлении залогом доли участника</td>
              <td class="graphMain bordered">Сведения о доверительном управляющем - российском или иностранном юридическом лице</td>
              <td class="graphMain bordered">Сведения о доверительном управляющем - физическом лице</td>
            </tr>
            <xsl:for-each select="feulci_res:UchrJuLRos">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:UchrJuLIn">
        <div class="title marg-top">Сведения об учредителе (участнике) - иностранном юридическом лице</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Сведения об ограничении доступа к сведениям об учредителе (участнике)</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о наименовании и ИНН юридического лица</td>
              <td class="graphMain bordered">Сведения о наименовании иностранного юридического лица в латинской транскрипции</td>
              <td class="graphMain bordered">Сведения о регистрации в стране происхождения</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике)</td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения о предусмотренном корпоративным договором объеме правомочий участника хозяйственного общества (количество голосов, приходящихся на долю участника хозяйственного общества непропорционально размеру этой доли)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
              <td class="graphMain bordered">Сведения об управлении залогом доли участника</td>
              <td class="graphMain bordered">Сведения о доверительном управляющем - российском или иностранном юридическом лице</td>
              <td class="graphMain bordered">Сведения о доверительном управляющем - физическом лице</td>
            </tr>
            <xsl:for-each select="feulci_res:UchrJuLIn">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:UchrFL">
        <div class="title marg-top">Сведения об учредителе (участнике) - физическом лице</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">ОГРНИП (для учредителя полного товарищества или товарищества на вере)</td>
              <td class="graphMain bordered">Сведения об ограничении доступа к сведениям об учредителе (участнике)</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о ФИО и (при наличии) ИНН ФЛ</td>
              <td class="graphMain bordered">Сведения о фамилии, имени, отчестве физического лица по данным ЗАГС</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике)</td>
              <td class="graphMain bordered">Сведения о поле физического лица</td>
              <td class="graphMain bordered">Сведения о рождении физического лица</td>
              <td class="graphMain bordered">Сведения о гражданстве физического лица</td>
              <td class="graphMain bordered">Сведения о документе, удостоверяющем личность</td>
              <td class="graphMain bordered">Сведения об адресе места жительства в Российской Федерации (в структуре КЛАДР)</td>
              <td class="graphMain bordered">Сведения об адресе места жительства в Российской Федерации (в структуре ФИАС)</td>
              <td class="graphMain bordered">Сведения об адресе места жительства за пределами территории Российской Федерации</td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения о предусмотренном корпоративным договором объеме правомочий участника хозяйственного общества (количество голосов, приходящихся на долю участника хозяйственного общества непропорционально размеру этой доли)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
              <td class="graphMain bordered">Сведения об управлении залогом доли участника</td>
              <td class="graphMain bordered">Сведения о доверительном управляющем - российском или иностранном юридическом лице</td>
              <td class="graphMain bordered">Сведения о доверительном управляющем - ФЛ</td>
              <td class="graphMain bordered">Сведения о физическом лице, осуществляющем управление долей, переходящей в порядке наследования</td>
            </tr>
            <xsl:for-each select="feulci_res:UchrFL">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:UchrRFSubMO">
        <div class="title marg-top">Сведения об учредителе (участнике) - Российской Федерации, субъекте Российской Федерации, муниципальном образовании</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Сведения об ограничении доступа к сведениям об учредителе (участнике)</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Код вида учредителя (1 - если учредителем (участником) является Российская Федерация; 2 - если учредителем (участником) является субъект Российской организации; 3 - если учредителем (участником) является муниципальное образование)</td>
              <td class="graphMain bordered">Наименование муниципального образования</td>
              <td class="graphMain bordered">Код субъекта Российской Федерации, который является учредителем (участником) юридического лица или на территории которого находится муниципальное образование, которое является учредителем (участником) юридического лица</td>
              <td class="graphMain bordered">Наименование субъекта Российской Федерации</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике)</td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения о предусмотренном корпоративным договором объеме правомочий участника хозяйственного общества (количество голосов, приходящихся на долю участника хозяйственного общества непропорционально размеру этой доли)</td>
              <td class="graphMain bordered">Сведения об органе государственной власти, органе местного самоуправления или о юридическом лице, осуществляющем права учредителя (участника)</td>
              <td class="graphMain bordered">Сведения о физическом лице, осуществляющем права учредителя (участника)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
              <td class="graphMain bordered">Сведения об управлении залогом доли участника</td>
              <td class="graphMain bordered">Сведения о доверительном управляющем - российском юридическом лице</td>
            </tr>
            <xsl:for-each select="feulci_res:UchrRFSubMO">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:UchrPIF">
        <div class="title marg-top">Сведения о паевом инвестиционном фонде, в состав имущества которого включена доля в уставном капитале</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Сведения об ограничении доступа к сведениям об учредителе (участнике)</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Сведения о названии (индивидуальном обозначении) паевого инвестиционного фонда</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике)</td>
              <td class="graphMain bordered">Сведения об управляющей компании паевого инвестиционного фонда</td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения о предусмотренном корпоративным договором объеме правомочий участника хозяйственного общества (количество голосов, приходящихся на долю участника хозяйственного общества непропорционально размеру этой доли)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
              <td class="graphMain bordered">Сведения об управлении залогом доли участника</td>
            </tr>
            <xsl:for-each select="feulci_res:UchrPIF">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:UchrDogInvTov">
        <div class="title marg-top">Сведения о включении доли в уставном / складочном капитале создаваемого юридического лица в состав общего имущества участников договора инвестиционного товарищества</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Сведения об ограничении доступа к сведениям об учредителе (участнике)</td>
              <td class="graphMain bordered">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</td>
              <td class="graphMain bordered">Индивидуальные признаки договора инвестиционного товарищества</td>
              <td class="graphMain bordered">Сведения об уполномоченном управляющем товарище - российском юридическом лице</td>
              <td class="graphMain bordered">Сведения об уполномоченном управляющем товарище - иностранном юридическом лице</td>
              <td class="graphMain bordered">Сведения о недостоверности данных об учредителе (участнике) </td>
              <td class="graphMain bordered">Сведения о доле учредителя (участника)</td>
              <td class="graphMain bordered">Сведения о предусмотренном корпоративным договором объеме правомочий участника хозяйственного общества (количество голосов, приходящихся на долю участника хозяйственного общества непропорционально размеру этой доли)</td>
              <td class="graphMain bordered">Сведения об обременении доли участника</td>
              <td class="graphMain bordered">Сведения об управлении залогом доли участника</td>
            </tr>
            <xsl:for-each select="feulci_res:UchrDogInvTov">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUprOrgsType -->
  <xsl:template match="feulci_res:SvJuL_SvUprOrgs">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:NaimINNUL">
            <xsl:apply-templates select="feulci_res:NaimINNUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvRegIn">
            <xsl:apply-templates select="feulci_res:SvRegIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNedDanUprOrg">
            <xsl:apply-templates select="feulci_res:SvNedDanUprOrg">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvPredUL">
            <xsl:apply-templates select="feulci_res:SvPredUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvAkRAFP">
            <xsl:apply-templates select="feulci_res:SvAkRAFP">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvAdrRF">
            <xsl:apply-templates select="feulci_res:SvAdrRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNomTel">
            <xsl:apply-templates select="feulci_res:SvNomTel">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:PredInUL">
            <xsl:apply-templates select="feulci_res:PredInUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUstKapType -->
  <xsl:template match="feulci_res:SvJuL_SvUstKap">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида капитала</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimVidKap" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Размер в рублях</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:SumKap" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:RubFraction">
        <div class="title marg-top">Доля рубля в капитале</div>
        <div>
          <xsl:apply-templates select="feulci_res:RubFraction">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvedUmUK">
        <div class="title marg-top">Сведения о нахождении хозяйственного общества в процессе уменьшения уставного капитала</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvedUmUK">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvZapEGRULType -->
  <xsl:template match="feulci_res:SvJuL_SvZapEGRUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:IdZap" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GRN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataZap" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:KodSPVZ" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimVidZap" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:KodNO" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimNO" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvZajavFL">
            <xsl:apply-templates select="feulci_res:SvZajavFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvedPredDoc">
            <xsl:apply-templates select="feulci_res:SvedPredDoc">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvSvid">
            <xsl:apply-templates select="feulci_res:SvSvid">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIsprPred">
            <xsl:apply-templates select="feulci_res:GrnDataIsprPred">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataNedPred">
            <xsl:apply-templates select="feulci_res:GrnDataNedPred">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvStatusZap">
            <xsl:apply-templates select="feulci_res:SvStatusZap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvedDolzhnFLType -->
  <xsl:template match="feulci_res:SvJuL_SvedDolzhnFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvFIOZAGS">
            <xsl:apply-templates select="feulci_res:SvFIOZAGS">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvDolzhn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNomTel">
            <xsl:apply-templates select="feulci_res:SvNomTel">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNedDanDolzhnFL">
            <xsl:apply-templates select="feulci_res:SvNedDanDolzhnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvPolFL">
            <xsl:apply-templates select="feulci_res:SvPolFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvRozhdFL">
            <xsl:apply-templates select="feulci_res:SvRozhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvGrazhdFL">
            <xsl:apply-templates select="feulci_res:SvGrazhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:UdLichnFL">
            <xsl:apply-templates select="feulci_res:UdLichnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdresMZhRF">
            <xsl:apply-templates select="feulci_res:AdresMZhRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMZhFIAS">
            <xsl:apply-templates select="feulci_res:AdrMZhFIAS">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMZhIn">
            <xsl:apply-templates select="feulci_res:AdrMZhIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvDiskv">
            <xsl:apply-templates select="feulci_res:SvDiskv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvMNULType -->
  <xsl:template match="feulci_res:SvMNUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:IdNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Уникальный идентификатор адресного объекта в ГАР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:IdNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Region" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:MunicipRayon">
        <div class="title marg-top">Муниципальный район/ городской округ/ внутригородская территория города федерального значения/ муниципальный округ</div>
        <div>
          <xsl:apply-templates select="feulci_res:MunicipRayon">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GorodSelPoselen">
        <div class="title marg-top">Городское поселение / сельское поселение / межселенная территория в составе муниципального района / внутригородской район городского округа</div>
        <div>
          <xsl:apply-templates select="feulci_res:GorodSelPoselen">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaselenPunkt">
        <div class="title marg-top">Населенный пункт (город, деревня, село и прочее)</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaselenPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNaimPolnType -->
  <xsl:template match="feulci_res:SvNaim">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNaimJuLKodOkinType -->
  <xsl:template match="feulci_res:SvNaimJuLKodOkin">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:KodOkin" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimOkin" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNaimPolnType -->
  <xsl:template match="feulci_res:SvNaimJuLPolnIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNaimSokrType -->
  <xsl:template match="feulci_res:SvNaimJuLSokr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Сокращенное наименование</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimSokr" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения
                    </div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных
                        сведениях
                    </div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNaimSokrType -->
  <xsl:template match="feulci_res:SvNaimJuLSokrIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Сокращенное наименование</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimSokr" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения
                    </div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных
                        сведениях
                    </div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNaimPIFType -->
  <xsl:template match="feulci_res:SvNaimPIF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Название (индивидуальное обозначение) паевого инвестиционного фонда</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimPIF">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNaimPolnType -->
  <xsl:template match="feulci_res:SvNaimULPolnIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNedAdresULType -->
  <xsl:template match="feulci_res:SvNedAdresUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="feulci_res:PriznNedAdresUL='1'">
              <xsl:text>связь с юридическим лицом по указанному в ЕГРЮЛ адресу отсутствует</xsl:text>
            </xsl:when>
            <xsl:when test="feulci_res:PriznNedAdresUL='2'">
              <xsl:text>адрес</xsl:text>
            </xsl:when>
            <xsl:when test="feulci_res:PriznNedAdresUL='3'">
              <xsl:text>сведения об адресе являются недостоверными на основании решения суда</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="feulci_res:PriznNedAdresUL" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:TekstNedAdresYUL" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:ReshSudNedAdr">
            <xsl:apply-templates select="feulci_res:ReshSudNedAdr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNedDanDolzhnFLType -->
  <xsl:template match="feulci_res:SvNedDanDolzhnFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="feulci_res:PriznNedDanDolzhnFL='1'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:when test="feulci_res:PriznNedDanDolzhnFL='2'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:when test="feulci_res:PriznNedDanDolzhnFL='3'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="feulci_res:PriznNedDanDolzhnFL" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:TekstNedDanDolzhnFL" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:ReshSudNedDanDolzhnFL">
            <xsl:apply-templates select="feulci_res:ReshSudNedDanDolzhnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNedDanUchrType -->
  <xsl:template match="feulci_res:SvNedDanUchr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="feulci_res:PriznNedDanUchr='1'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:when test="feulci_res:PriznNedDanUchr='2'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:when test="feulci_res:PriznNedDanUchr='3'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="feulci_res:PriznNedDanUchr" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:TekstNedDanUchr" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:ReshSudNedDanUchr">
            <xsl:apply-templates select="feulci_res:ReshSudNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNedDanUprOrgType -->
  <xsl:template match="feulci_res:SvNedDanUprOrg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="feulci_res:PriznNedDanUprOrg='2'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:when test="feulci_res:PriznNedDanUprOrg='3'">
              <xsl:text>признак недостоверности</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="feulci_res:PriznNedDanUprOrg" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:TekstNedDanUprOrg" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:ReshSudNedDanUprOrg">
            <xsl:apply-templates select="feulci_res:ReshSudNedDanUprOrg">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNomTelType -->
  <xsl:template match="feulci_res:SvNomTel">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Контактный телефон</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NomTel" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvNotUdDogZalType -->
  <xsl:template match="feulci_res:SvNotUdDogZal">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:SvNotary">
        <div class="title marg-top">ФИО и (при наличии) ИНН нотариуса, удостоверившего договор залога</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNotary">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер договора залога</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Nomer" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата договора залога</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Data" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvFlEGRULType -->
  <xsl:template match="feulci_res:SvNotary">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:MiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:MiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:INNFL">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН ФЛ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INNFL" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvOKVEDOsnType -->
  <xsl:template match="feulci_res:SvOKVEDDop">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:KodOKVED" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:NaimOKVED">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:PrVersOKVED" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvOKVEDOsnType -->
  <xsl:template match="feulci_res:SvOKVEDOsn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код по Общероссийскому классификатору видов экономической деятельности</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodOKVED" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида деятельности по Общероссийскому классификатору видов экономической деятельности</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimOKVED">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:PrVersOKVED">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак версии Общероссийского классификатора видов экономической деятельности</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:PrVersOKVED" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvObjemPravType -->
  <xsl:template match="feulci_res:SvObjemPrav">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Объем правомочий</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:ObjemPrav" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvObremType -->
  <xsl:template match="feulci_res:SvObrem">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:VidObrem" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:SrokObrem">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:ReshSud">
            <xsl:apply-templates select="feulci_res:ReshSud">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvZalogFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvZalogUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvOrgOsushhPrType -->
  <xsl:template match="feulci_res:SvOrgOsushhPr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimINNUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvPolFLType -->
  <xsl:template match="feulci_res:SvPolFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Пол</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Pol" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvPolFLType -->
  <xsl:template match="feulci_res:SvPolFl">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Пол</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Pol" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvPredULType -->
  <xsl:template match="feulci_res:SvPredUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование представительства или филиала в Российской Федерации, через которое иностранное ЮЛ осуществляет полномочия управляющей организации</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimPredUL">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvFilialType -->
  <xsl:template match="feulci_res:SvPredstav">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNaim">
            <xsl:apply-templates select="feulci_res:SvNaim">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMNRF">
            <xsl:apply-templates select="feulci_res:AdrMNRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMNFIAS">
            <xsl:apply-templates select="feulci_res:AdrMNFIAS">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMNIn">
            <xsl:apply-templates select="feulci_res:AdrMNIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUchetNoFilial">
            <xsl:apply-templates select="feulci_res:SvUchetNoFilial">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvPriostLicType -->
  <xsl:template match="feulci_res:SvPriostLic">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата приостановления действия лицензии</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:DataPriostLic" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование лицензирующего органа, приостановившего действие лицензии</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:LicOrgPriostLic">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvRegInEGRULType -->
  <xsl:template match="feulci_res:SvRegIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код страны происхождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OKSM" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны происхождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimStran" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:DataReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата регистрации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:DataReg" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:RegNomer">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регистрационный номер</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:RegNomer" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:NaimRegOrg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование регистрирующего органа</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="feulci_res:NaimRegOrg">
                <xsl:value-of select="." />
                <xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if>
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:KodNPStrReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код налогоплательщика в стране происхождения или аналог</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:KodNPStrReg" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:AdrStr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес (место нахождения) в стране происхождения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:AdrStr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvRegInULType -->
  <xsl:template match="feulci_res:SvRegInUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:INNUL">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INNUL" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование иностранного юридического лица, принявшего решение об изменении своего личного закона, в русской транскрипции</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimULPolnRus">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:NaimULPolnLat">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Полное наименование иностранного юридического лица, принявшего решение об изменении своего личного закона, в латинской транскрипции</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="feulci_res:NaimULPolnLat">
                <xsl:value-of select="." />
                <xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if>
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:OKSM">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны происхождения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:OKSM" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны происхождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimStran" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:RegNomer">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регистрационный номер</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:RegNomer" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:KodIOStrReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код налогоплательщика в стране происхождения или аналог</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:KodIOStrReg" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvRegOldType -->
  <xsl:template match="feulci_res:SvRegOld">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:RegNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регистрационный номер, присвоенный юридическому лицу до 1 июля 2002 года</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:RegNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:DataReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата регистрации юридического лица до 1 июля 2002 года</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:DataReg" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:NaimRo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование органа, зарегистрировавшего юридическое лицо до 1 июля 2002 года</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="feulci_res:NaimRo">
                <xsl:value-of select="." />
                <xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if>
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvReorgUlType -->
  <xsl:template match="feulci_res:SvReorgUl">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:OGRN" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:Inn" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:NaimUlPoln">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SostUl" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataIspr">
            <xsl:apply-templates select="feulci_res:GrnDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvReshIzmMNType -->
  <xsl:template match="feulci_res:SvReshIzmMN">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Region">
        <div class="title marg-top">Субъект Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feulci_res:Region">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Raion">
        <div class="title marg-top">Район (Наименование единицы административно-территориального деления второго уровня)</div>
        <div>
          <xsl:apply-templates select="feulci_res:Raion">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:Gorod">
        <div class="title marg-top">Город</div>
        <div>
          <xsl:apply-templates select="feulci_res:Gorod">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaselPunkt">
        <div class="title marg-top">Населенный пункт</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaselPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:TekstReshIzmMN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Текст, выводимый в выписке в строке с наименованием «Дополнительные сведения»</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:TekstReshIzmMN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvRozhdFLType -->
  <xsl:template match="feulci_res:SvRozhdFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:DataRozhd" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:MestoRozhd">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Место рождения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:MestoRozhd" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:PrDataRozhd">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак полноты представляемой даты рождения физического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:PrDataRozhd" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvStatusZapType -->
  <xsl:template match="feulci_res:SvStatusZap">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:GrnDataNed">
        <div class="title marg-top">ГРН и дата внесения записи, которой запись признана недействительной</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataNed">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата записи, которой внесены исправления в связи с технической ошибкой</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Системный идентификатор записи</td>
              <td class="graphMain bordered">Государственный регистрационный номер записи ЕГРЮЛ</td>
              <td class="graphMain bordered">Дата внесения записи в ЕГРЮЛ</td>
            </tr>
            <xsl:for-each select="feulci_res:GrnDataIspr">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvSvidType -->
  <xsl:template match="feulci_res:SvSvid">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:Seria" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:Number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DataVidSvid" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataSvidNed">
            <xsl:apply-templates select="feulci_res:GrnDataSvidNed">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUlSlojnReorgType -->
  <xsl:template match="feulci_res:SvUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OGRN" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimULPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUchetNoFilialType -->
  <xsl:template match="feulci_res:SvUchetNoFilial">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">КПП филиала/представительства</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KPP" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата постановки на учет в налоговом органе</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:DataPostUch" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа по справочнику СОУН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodNo" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование налогового органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimNo" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUlSlojnReorgType -->
  <xsl:template match="feulci_res:SvUlSlojnReorg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OGRN" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimULPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUpOrgPIFType -->
  <xsl:template match="feulci_res:SvUpOrgPIF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:UprOrgPif">
        <div class="title marg-top">Наименование и (при наличии) ОГРН и ИНН управляющей компании паевого инвестиционного фонда</div>
        <div>
          <xsl:apply-templates select="feulci_res:UprOrgPif">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUpTovInULType -->
  <xsl:template match="feulci_res:SvUpTovInUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:NaimINNUL">
        <div class="title marg-top">Сведения об ИНН и наименовании иностранного юридического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaimINNUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvRegIn">
        <div class="title marg-top">Сведения о регистрации иностранного юридического лица в стране происхождения</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvRegIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvPredUL">
        <div class="title marg-top">Сведения о наименовании представительства или филиала в Российской Федерации, через которое иностранное юридическое лицо осуществляет полномочия управляющей организации</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvPredUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvAkRAFP">
        <div class="title marg-top">Сведения об аккредитации представительства или филиала в Российской Федерации, через которое иностранное юридическое лицо осуществляет полномочия управляющей организации</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvAkRAFP">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvJulEGRULType -->
  <xsl:template match="feulci_res:SvUpTovUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:OGRN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер (ОГРН) юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:OGRN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimJuLPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUlSlojnReorgType -->
  <xsl:template match="feulci_res:SvUprOrg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OGRN" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimULPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUprZalFLType -->
  <xsl:template match="feulci_res:SvUprZalFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ОГРНИП индивидуального предпринимателя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:OGRNIP" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:SvFL">
        <div class="title marg-top">Сведения о фамилии, имени, отчестве и ИНН индивидуального предпринимателя</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUprZalULType -->
  <xsl:template match="feulci_res:SvUprZalUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:NaimINNUL">
        <div class="title marg-top">Сведения о наименовании, ОГРН и ИНН юридического лица - управляющего залогом</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaimINNUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvNaimULPolnIn">
        <div class="title marg-top">Сведения о наименовании иностранного юридического лица - управляющего залогом в латинской транскрипции</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNaimULPolnIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvRegIn">
        <div class="title marg-top">Сведения о регистрации иностранного юридического лица - управляющего залогом в стране происхождения</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvRegIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvUpravZalType -->
  <xsl:template match="feulci_res:SvUpravZal">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvNotUdDogZal">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvDogUpravZal">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvUprZalFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvUprZalUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvZajavFLType -->
  <xsl:template match="feulci_res:SvZajavFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:VidZajav">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUL">
            <xsl:apply-templates select="feulci_res:SvUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUprOrg">
            <xsl:apply-templates select="feulci_res:SvUprOrg">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvZalogFLType -->
  <xsl:template match="feulci_res:SvZalogFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:GrnDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvFL">
        <div class="title marg-top">Сведения о фамилии, имени, отчестве и ИНН физического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvPolFL">
        <div class="title marg-top">Сведения о поле физического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvPolFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvRozhdFL">
        <div class="title marg-top">Сведения о рождении физического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvRozhdFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvGrazhdFL">
        <div class="title marg-top">Сведения о гражданстве физического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvGrazhdFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:UdLichnFL">
        <div class="title marg-top">Сведения о документе, удостоверяющем личность физического лица</div>
        <div>
          <xsl:apply-templates select="feulci_res:UdLichnFL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:AdresMZhRF">
        <div class="title marg-top">Сведения об адресе места жительства в Российской Федерации (в структуре КЛАДР)</div>
        <div>
          <xsl:apply-templates select="feulci_res:AdresMZhRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:AdrMZhIn">
        <div class="title marg-top">Сведения об адресе места жительства за пределами территории Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feulci_res:AdrMZhIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvNotUdDogZal">
        <div class="title marg-top">Сведения о нотариальном удостоверении договора залога</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNotUdDogZal">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvZalogULType -->
  <xsl:template match="feulci_res:SvZalogUL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:GrnDataPerv">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ сведений о данном лице</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataPerv">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:NaimINNUL">
        <div class="title marg-top">Сведения о наименовании и (при наличии) ОГРН и ИНН ЮЛ</div>
        <div>
          <xsl:apply-templates select="feulci_res:NaimINNUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvNaimULPolnIn">
        <div class="title marg-top">Сведения о наименовании иностранного юридического лица - залогодержателя в латинской транскрипции</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNaimULPolnIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvRegIn">
        <div class="title marg-top">Сведения о регистрации в стране происхождения</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvRegIn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:SvNotUdDogZal">
        <div class="title marg-top">Сведения о нотариальном удостоверении договора залога</div>
        <div>
          <xsl:apply-templates select="feulci_res:SvNotUdDogZal">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvedPredDocType -->
  <xsl:template match="feulci_res:SvedPredDoc">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimDoc" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NomDoc" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:DateDoc" mode="russian_date" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvedUmUKType -->
  <xsl:template match="feulci_res:SvedUmUK">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:VelUmUK">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Величина, на которую уменьшается уставный капитал (в рублях)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:VelUmUK" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:DataResh">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата принятия решения об уменьшении уставного капитала</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:DataResh" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:UchrDogInvTovType -->
  <xsl:template match="feulci_res:UchrDogInvTov">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:InPrDogInvTov">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUpTovUL">
            <xsl:apply-templates select="feulci_res:SvUpTovUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUpTovInUL">
            <xsl:apply-templates select="feulci_res:SvUpTovInUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNedDanUchr">
            <xsl:apply-templates select="feulci_res:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:DoljaUstKap">
            <xsl:apply-templates select="feulci_res:DoljaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObjemPrav">
            <xsl:apply-templates select="feulci_res:SvObjemPrav">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObrem">
            <xsl:apply-templates select="feulci_res:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUpravZal">
            <xsl:apply-templates select="feulci_res:SvUpravZal">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:UchrFLType -->
  <xsl:template match="feulci_res:UchrFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:OGRNIP" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvFl">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvFIOZAGS">
            <xsl:apply-templates select="feulci_res:SvFIOZAGS">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNedDanUchr">
            <xsl:apply-templates select="feulci_res:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvPolFL">
            <xsl:apply-templates select="feulci_res:SvPolFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvRozhdFL">
            <xsl:apply-templates select="feulci_res:SvRozhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvGrazhdFL">
            <xsl:apply-templates select="feulci_res:SvGrazhdFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:UdLichnFL">
            <xsl:apply-templates select="feulci_res:UdLichnFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdresMZhRF">
            <xsl:apply-templates select="feulci_res:AdresMZhRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMZhFIAS">
            <xsl:apply-templates select="feulci_res:AdrMZhFIAS">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:AdrMZhIn">
            <xsl:apply-templates select="feulci_res:AdrMZhIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:DoljaUstKap">
            <xsl:apply-templates select="feulci_res:DoljaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObjemPrav">
            <xsl:apply-templates select="feulci_res:SvObjemPrav">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObrem">
            <xsl:apply-templates select="feulci_res:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUpravZal">
            <xsl:apply-templates select="feulci_res:SvUpravZal">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvDovUprUL">
            <xsl:apply-templates select="feulci_res:SvDovUprUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvDovUprFL">
            <xsl:apply-templates select="feulci_res:SvDovUprFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:LicoUprNasl">
            <xsl:apply-templates select="feulci_res:LicoUprNasl">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:UchrJuLInType -->
  <xsl:template match="feulci_res:UchrJuLIn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimINNUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNaimULPolnIn">
            <xsl:apply-templates select="feulci_res:SvNaimULPolnIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvRegIn">
            <xsl:apply-templates select="feulci_res:SvRegIn">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNedDanUchr">
            <xsl:apply-templates select="feulci_res:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:DoljaUstKap">
            <xsl:apply-templates select="feulci_res:DoljaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObjemPrav">
            <xsl:apply-templates select="feulci_res:SvObjemPrav">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObrem">
            <xsl:apply-templates select="feulci_res:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUpravZal">
            <xsl:apply-templates select="feulci_res:SvUpravZal">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvDovUprUL">
            <xsl:apply-templates select="feulci_res:SvDovUprUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvDovUprFL">
            <xsl:apply-templates select="feulci_res:SvDovUprFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:UchrJuLRosType -->
  <xsl:template match="feulci_res:UchrJuLRos">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:NaimINNUL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvRegOld">
            <xsl:apply-templates select="feulci_res:SvRegOld">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNedDanUchr">
            <xsl:apply-templates select="feulci_res:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:DoljaUstKap">
            <xsl:apply-templates select="feulci_res:DoljaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObjemPrav">
            <xsl:apply-templates select="feulci_res:SvObjemPrav">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObrem">
            <xsl:apply-templates select="feulci_res:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUpravZal">
            <xsl:apply-templates select="feulci_res:SvUpravZal">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvDovUprUL">
            <xsl:apply-templates select="feulci_res:SvDovUprUL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvDovUprFL">
            <xsl:apply-templates select="feulci_res:SvDovUprFL">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:UchrPIFType -->
  <xsl:template match="feulci_res:UchrPIF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvNaimPIF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNedDanUchr">
            <xsl:apply-templates select="feulci_res:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:SvUpOrgPIF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:DoljaUstKap">
            <xsl:apply-templates select="feulci_res:DoljaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObjemPrav">
            <xsl:apply-templates select="feulci_res:SvObjemPrav">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObrem">
            <xsl:apply-templates select="feulci_res:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUpravZal">
            <xsl:apply-templates select="feulci_res:SvUpravZal">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:UchrRFSubMOType -->
  <xsl:template match="feulci_res:UchrRFSubMO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:OgrDosSv">
            <xsl:apply-templates select="feulci_res:OgrDosSv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:GrnDataPerv">
            <xsl:apply-templates select="feulci_res:GrnDataPerv">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="feulci_res:KodUrchRFSubMo='1'">
              <xsl:text>если учредителем (участником) является Российская Федерация</xsl:text>
            </xsl:when>
            <xsl:when test="feulci_res:KodUrchRFSubMo='2'">
              <xsl:text>если учредителем (участником) является субъект Российской организации</xsl:text>
            </xsl:when>
            <xsl:when test="feulci_res:KodUrchRFSubMo='3'">
              <xsl:text>если учредителем (участником) является муниципальное образование)</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="feulci_res:KodUrchRFSubMo" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feulci_res:NaimMo">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:RegionKod" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:RegionName" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvNedDanUchr">
            <xsl:apply-templates select="feulci_res:SvNedDanUchr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:DoljaUstKap">
            <xsl:apply-templates select="feulci_res:DoljaUstKap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObjemPrav">
            <xsl:apply-templates select="feulci_res:SvObjemPrav">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvOrgOsushhPr">
            <xsl:apply-templates select="feulci_res:SvOrgOsushhPr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvFLOsushhPr">
            <xsl:apply-templates select="feulci_res:SvFLOsushhPr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvObrem">
            <xsl:apply-templates select="feulci_res:SvObrem">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvUpravZal">
            <xsl:apply-templates select="feulci_res:SvUpravZal">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feulci_res:SvDovYprULRF">
            <xsl:apply-templates select="feulci_res:SvDovYprULRF">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:UdLichnFLType -->
  <xsl:template match="feulci_res:UdLichnFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида документа по справочнику СПДУЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodVidDok" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimDok" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Серия и номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:SerNomDok" />
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:DataDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата выдачи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:DataDok" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:VydDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Кем выдан</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="feulci_res:VydDok">
                <xsl:value-of select="." />
                <xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if>
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:KodVydDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код подразделения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:KodVydDok" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimP100Type -->
  <xsl:template match="feulci_res:Ulica">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:Tip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип элемента</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:Tip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:SvJulEGRULType -->
  <xsl:template match="feulci_res:UprOrgPif">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feulci_res:OGRN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер (ОГРН) юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:OGRN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feulci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feulci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feulci_res:NaimJuLPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feulci_res:GrnData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feulci_res:GrnDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feulci_res:GrnDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:VidZajavType -->
  <xsl:template match="feulci_res:VidZajav">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код по справочнику СЗОЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:KodSZOUL" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование по справочнику СЗОЮЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feulci_res:NaimSZOUL" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feulci_res:TipNaimPType -->
  <xsl:template match="feulci_res:Zdanie">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:Tip" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feulci_res:Naim" />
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
  <xsl:template match="//*[local-name()='FNSEGRULClosedInfResponse']//*" priority="-1">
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