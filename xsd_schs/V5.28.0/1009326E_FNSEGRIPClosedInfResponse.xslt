<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:feipci_res="urn:customs.ru:Information:SQDocuments:FNSEGRIPClosedInfResponse:5.28.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0">
  <!-- Шаблон для типа FNSEGRIPClosedInfResponseType -->
  <xsl:template match="feipci_res:FNSEGRIPClosedInfResponse">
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
                    <b>Рассылка ФНС закрытых сведений из ЕГРИП органам государственной власти, имеющим право на получение закрытых сведений</b>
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
              <td class="annot graphMain" style="width:50%">Идентификатор документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feipci_res:IDDok" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Идентификатор файла</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feipci_res:IDFile" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Версия формата</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feipci_res:VersForm" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Тип информации</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feipci_res:TipInf" />
              </td>
            </tr>
          </table>
          <xsl:if test="feipci_res:VersProg">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Версия передающей программы</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feipci_res:VersProg" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_DataVyp">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Дата формирования сведений из ЕГРИП в отношении индивидуального предпринимателя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feipci_res:SvIP_DataVyp" mode="russian_date" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">ОГРНИП - Основной государственный регистрационный номер индивидуального предпринимателя</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feipci_res:SvIP_OGRNIP" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата присвоения ОГРНИП</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feipci_res:SvIP_DataOGRNIP" mode="russian_date" />
              </td>
            </tr>
          </table>
          <xsl:if test="feipci_res:SvIP_INNFL">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ИНН физического лица</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="feipci_res:SvIP_INNFL" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код вида предпринимательства: индивидуальный предприниматель/глава крестьянского (фермерского) хозяйства, где: 1 – индивидуальный предприниматель; 2 – глава крестьянского фермерского хозяйства</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feipci_res:SvIP_KodVidIP" mode="translate_number" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Наименование вида предпринимательской деятельности</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="feipci_res:SvIP_NaimVidIP" />
              </td>
            </tr>
          </table>
          <xsl:if test="feipci_res:Sv_IP">
            <div class="title marg-top">Фамилия, имя, отчество и пол индивидуального предпринимателя или главы КФХ</div>
            <div>
              <xsl:apply-templates select="feipci_res:Sv_IP">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_FIOZAGS">
            <div class="title marg-top">Сведения о фамилии, имени, отчестве индивидуального предпринимателя или главы КФХ по данным ЗАГС</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_FIOZAGS">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvRozhd">
            <div class="title marg-top">Сведения о рождении</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvRozhd">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvGrazhd">
            <div class="title marg-top">Сведения о гражданстве</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvGrazhd">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvUdLichnFL">
            <div class="title marg-top">Сведения о документе, удостоверяющем личность физического лица</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvUdLichnFL">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvPravZhitRF">
            <div class="title marg-top">Сведения о документе, подтверждающем право иностранного гражданина или лица без гражданства временно или постоянно проживать на территории Российской Федерации</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvPravZhitRF">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvAdrMZh">
            <div class="title marg-top">Сведения об адресе (месте жительства) индивидуального предпринимателя или главы КФХ</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvAdrMZh">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvAdrElPochta">
            <div class="title marg-top">Сведения об адресе электронной почты индивидуального предпринимателя или крестьянского (фермерского) хозяйства</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvAdrElPochta">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvRegIP">
            <div class="title marg-top">Сведения о регистрации индивидуального предпринимателя или крестьянского (фермерского) хозяйства</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvRegIP">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvRegOrg">
            <div class="title marg-top">Сведения о регистрирующем органе по месту жительства ИП или главы КФХ</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvRegOrg">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvStatus">
            <div class="title marg-top">Сведения о состоянии (статусе) ИП или КФХ</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvStatus">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvPrekrasch">
            <div class="title marg-top">Сведения о прекращении деятельности в качестве ИП или о прекращении КФХ</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvPrekrasch">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvUchetNO">
            <div class="title marg-top">Сведения об учете в налоговом органе</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvUchetNO">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvRegPF">
            <div class="title marg-top">Регистрационный номер в территориальном органе Пенсионного фонда Российской Федерации</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvRegPF">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvRegFSS">
            <div class="title marg-top">Сведения о регистрации в качестве страхователя в исполнительном органе Фонда социального страхования Российской Федерации</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvIP_SvRegFSS">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvRegSFR">
            <div class="title marg-top">Сведения о регистрации в качестве страхователя в территориальном органе Социального Фонда России</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvRegSFR">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SSvIP_SvOKVED">
            <div class="title marg-top">Сведения о кодах по ОКВЭД заявительного типа</div>
            <div>
              <xsl:apply-templates select="feipci_res:SSvIP_SvOKVED">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvOKVEDOtch">
            <div class="title marg-top">Сведения о кодах по ОКВЭД отчетного типа</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvOKVEDOtch">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="feipci_res:SvIP_SvLicenzija">
            <div class="title marg-top">Сведения о лицензиях, выданных индивидуальному предпринимателю</div>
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
                  <td class="graphMain bordered">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в сведениях о выдаче лицензии</td>
                  <td class="graphMain bordered">ГРН внесения в ЕГРИП записи о выдаче лицензии</td>
                  <td class="graphMain bordered">Сведения о приостановлении действия лицензии</td>
                </tr>
                <xsl:for-each select="feipci_res:SvIP_SvLicenzija">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <div class="title marg-top">Сведения о записях, внесенных в ЕГРИП</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Системный идентификатор записи</td>
                <td class="graphMain bordered">Государственный регистрационный номер записи</td>
                <td class="graphMain bordered">Дата внесения записи в ЕГРИП</td>
                <td class="graphMain bordered">Код вида записи (причины внесения записи в ЕГРИП) по справочнику СПВЗ</td>
                <td class="graphMain bordered">Наименование вида записи (причины внесения записи в ЕГРИП) </td>
                <td class="graphMain bordered">Код регистрирующего органа по справочнику СОУН</td>
                <td class="graphMain bordered">Наименование регистрирующего (налогового) органа</td>
                <td class="graphMain bordered">Сведения о документах, представленных при внесении записи в ЕГРИП</td>
                <td class="graphMain bordered">Сведения о свидетельстве, подтверждающем факт внесения записи в ЕГРИП</td>
                <td class="graphMain bordered">ГРН и дата записи, в которую внесены исправления</td>
                <td class="graphMain bordered">ГРН и дата записи, которая признана недействительной</td>
                <td class="graphMain bordered">Сведения о статусе записи</td>
              </tr>
              <xsl:for-each select="feipci_res:SvIP_SvZapEGRIP">
                <xsl:apply-templates select=".">
                  <xsl:with-param name="wdth" select="$w" />
                </xsl:apply-templates>
              </xsl:for-each>
            </tbody>
          </table>
          <xsl:if test="feipci_res:SvOxrOkrSr">
            <div class="title marg-top">Сведения о том, что индивидуальному предпринимателю принадлежит производственный объект, указанный в пункте 1 статьи 56.1 Федерального закона от 10.01.2002 № 7-ФЗ «Об охране окружающей среды», отчуждение которого возможно при наличии заключения уполномоченного Правительством Российской Федерации федерального органа исполнительной власти о финансовой обеспеченности индивидуального предпринимателя или уведомления о сделке, предусмотренных законодательством в области охраны окружающей среды</div>
            <div>
              <xsl:apply-templates select="feipci_res:SvOxrOkrSr">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimPType -->
  <xsl:template match="feipci_res:ElPlanStruktur">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimPType -->
  <xsl:template match="feipci_res:ElUlDorSeti">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvFIOType -->
  <xsl:template match="feipci_res:FIO_Lat">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:MiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:MiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvFIOType -->
  <xsl:template match="feipci_res:FIO_Rus">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:MiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:MiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimPType -->
  <xsl:template match="feipci_res:Gorod">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:VidNaimKodType -->
  <xsl:template match="feipci_res:GorodSelPoselen">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вид (код) элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:VidKod" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:GrnipType -->
  <xsl:template match="feipci_res:GrnDataSvidNed">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Grnip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Grnip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения в ЕГРИП записи, содержащей указанные сведения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:GrnipRecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:GrnipType -->
  <xsl:template match="feipci_res:GrnipData">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Grnip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Grnip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения в ЕГРИП записи, содержащей указанные сведения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:GrnipRecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:GrnipType -->
  <xsl:template match="feipci_res:GrnipDataIspr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Grnip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Grnip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения в ЕГРИП записи, содержащей указанные сведения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:GrnipRecordDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон с дублирующимся match закомментирован -->
  <!--
<xsl:template match="feipci_res:GrnipDataIspr">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><tr><td class="graphMain bordered"><xsl:apply-templates select="feipci_res:IdZap" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:apply-templates select="feipci_res:Grip" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:apply-templates select="feipci_res:DataZap" mode="russian_date" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></div></xsl:template>
-->
  <!-- Шаблон для типа feipci_res:GrnipDataType -->
  <xsl:template match="feipci_res:GrnipDataIsprPred">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Системный идентификатор записи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:IdZap" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:Grip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Grip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРИП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataZap" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:GrnipDataType -->
  <xsl:template match="feipci_res:GrnipDataNed">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Системный идентификатор записи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:IdZap" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:Grip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Grip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРИП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataZap" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:GrnipDataType -->
  <xsl:template match="feipci_res:GrnipDataNedPred">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Системный идентификатор записи</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:IdZap" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:Grip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер записи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Grip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата внесения записи в ЕГРИП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataZap" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:VidNaimKodType -->
  <xsl:template match="feipci_res:MunicipRayon">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вид (код) элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:VidKod" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimP100Type -->
  <xsl:template match="feipci_res:NaselPunkt">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Tip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип элемента</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Tip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimPType -->
  <xsl:template match="feipci_res:NaselenPunkt">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimPType -->
  <xsl:template match="feipci_res:PomeschKvartiry">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimPType -->
  <xsl:template match="feipci_res:PomeschZdaniya">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimPType -->
  <xsl:template match="feipci_res:Raion">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Tip" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:AdrElement30Type -->
  <xsl:template match="feipci_res:Region">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Tip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип элемента</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Tip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SSvIP_SvOKVEDType -->
  <xsl:template match="feipci_res:SSvIP_SvOKVED">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:SvOKVEDOsn">
        <div class="title marg-top">Сведения об основном виде деятельности</div>
        <div>
          <xsl:apply-templates select="feipci_res:SvOKVEDOsn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:SvOKVEDDop">
        <div class="title marg-top">Сведения о дополнительном виде деятельности</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Код по Общероссийскому классификатору видов экономической деятельности</td>
              <td class="graphMain bordered">Наименование вида деятельности по Общероссийскому классификатору видов экономической деятельности</td>
              <td class="graphMain bordered">Признак версии Общероссийского классификатора видов экономической деятельности</td>
              <td class="graphMain bordered">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</td>
              <td class="graphMain bordered">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</td>
            </tr>
            <xsl:for-each select="feipci_res:SvOKVEDDop">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_FIOZAGSType -->
  <xsl:template match="feipci_res:SvIP_FIOZAGS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Surname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Surname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:MiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:MiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи об исправлении технической ошибки в указанных свесведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvAdrElPochtaType -->
  <xsl:template match="feipci_res:SvIP_SvAdrElPochta">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Адрес электронной почты индивидуального предпринимателя или крестьянского (фермерского) хозяйства</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Email" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvAdrMZhType -->
  <xsl:template match="feipci_res:SvIP_SvAdrMZh">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:SvIP_SvAdrMZh_AdresRF">
        <div class="title marg-top">Сведения об адресе (месте жительства) индивидуального предпринимателя или главы КФХ (в структуре КЛАДР)</div>
        <div>
          <xsl:apply-templates select="feipci_res:SvIP_SvAdrMZh_AdresRF">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:SvIP_SvAdrMZh_AdresFIAS">
        <div class="title marg-top">Сведения об адресе (месте жительства) индивидуального предпринимателя или главы КФХ (в структуре ФИАС)</div>
        <div>
          <xsl:apply-templates select="feipci_res:SvIP_SvAdrMZh_AdresFIAS">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи об исправлении технической ошибки в указанных свесведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:AdrFIASType -->
  <xsl:template match="feipci_res:SvIP_SvAdrMZh_AdresFIAS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:IdNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Уникальный идентификатор адресного объекта в ГАР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:IdNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Субъект Российской Федерации (код)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Region" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:MunicipRayon">
        <div class="title marg-top">Муниципальный район/ городской округ/ внутригородская территория города федерального значения/ муниципальный округ</div>
        <div>
          <xsl:apply-templates select="feipci_res:MunicipRayon">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GorodSelPoselen">
        <div class="title marg-top">Городское поселение / сельское поселение / межселенная территория в составе муниципального района / внутригородской район городского округа</div>
        <div>
          <xsl:apply-templates select="feipci_res:GorodSelPoselen">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:NaselenPunkt">
        <div class="title marg-top">Населенный пункт (город, деревня, село и прочее)</div>
        <div>
          <xsl:apply-templates select="feipci_res:NaselenPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:ElPlanStruktur">
        <div class="title marg-top">Элемент планировочной структуры</div>
        <div>
          <xsl:apply-templates select="feipci_res:ElPlanStruktur">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:ElUlDorSeti">
        <div class="title marg-top">Элемент улично-дорожной сети</div>
        <div>
          <xsl:apply-templates select="feipci_res:ElUlDorSeti">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:Zdanie">
        <div class="title marg-top">Здание / сооружение</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Тип элемента</td>
              <td class="graphMain bordered">Наименование элемента</td>
            </tr>
            <xsl:for-each select="feipci_res:Zdanie">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:PomeschZdaniya">
        <div class="title marg-top">Помещение в пределах здания, сооружения</div>
        <div>
          <xsl:apply-templates select="feipci_res:PomeschZdaniya">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:PomeschKvartiry">
        <div class="title marg-top">Помещение в пределах квартиры</div>
        <div>
          <xsl:apply-templates select="feipci_res:PomeschKvartiry">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvAdrMZh_AdresRFType -->
  <xsl:template match="feipci_res:SvIP_SvAdrMZh_AdresRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Indeks">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Indeks" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код субъекта Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodRegion" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:KodAdrKladr">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код адреса по КЛАДР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:KodAdrKladr" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:Dom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дом (владение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Dom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:Korpus">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Корпус (строение и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Korpus" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:Kvart">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Квартира (офис и т.п.)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Kvart" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:Region">
        <div class="title marg-top">Субъект Российской Федерации</div>
        <div>
          <xsl:apply-templates select="feipci_res:Region">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:Raion">
        <div class="title marg-top">Район (улус и т.п.)</div>
        <div>
          <xsl:apply-templates select="feipci_res:Raion">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:Gorod">
        <div class="title marg-top">Город (волость и т.п.)</div>
        <div>
          <xsl:apply-templates select="feipci_res:Gorod">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:NaselPunkt">
        <div class="title marg-top">Населенный пункт (село и т.п.)</div>
        <div>
          <xsl:apply-templates select="feipci_res:NaselPunkt">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:Ulica">
        <div class="title marg-top">Улица (проспект, переулок и т.п.)</div>
        <div>
          <xsl:apply-templates select="feipci_res:Ulica">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvGrazhdType -->
  <xsl:template match="feipci_res:SvIP_SvGrazhd">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вид гражданства, где: 1 -  гражданин Российской Федерации; 2 - иностранный гражданин; 3 - лицо без гражданства</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="feipci_res:VidGrazhd='1'">
                <xsl:text>гражданин Российской Федерации</xsl:text>
              </xsl:when>
              <xsl:when test="feipci_res:VidGrazhd='2'">
                <xsl:text>иностранный гражданин</xsl:text>
              </xsl:when>
              <xsl:when test="feipci_res:VidGrazhd='3'">
                <xsl:text>лицо без гражданства</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="feipci_res:VidGrazhd" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:OKSM">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны, гражданином которой является физическое лицо</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:OKSM" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:NaimStran">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование страны по справочнику ОКСМ, гражданином которой является физическое лицо</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:NaimStran" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvLicenzijaType -->
  <xsl:template match="feipci_res:SvIP_SvLicenzija">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:SerNomLic" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:DataLic" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:DataNachLic" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:DataOkonchLic" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feipci_res:NaimLicVidDejat">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feipci_res:MestoDejjstLic">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feipci_res:LicOrgVydLic">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:GrnipDataIspr">
            <xsl:apply-templates select="feipci_res:GrnipDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:SvPriostLic">
            <xsl:apply-templates select="feipci_res:SvPriostLic">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvPravZhitRFType -->
  <xsl:template match="feipci_res:SvIP_SvPravZhitRF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:SrokDeistvDoc">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Срок действия документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:SrokDeistvDoc" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида документа по справочнику СПДУЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodVidDok" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimDok" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Серия и номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:SerNomDok" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:DataDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата выдачи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:DataDok" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:VydDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Кем выдан</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="feipci_res:VydDok">
                <xsl:value-of select="." />
                <xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if>
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:KodVydDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код подразделения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:KodVydDok" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvPrekraschType -->
  <xsl:template match="feipci_res:SvIP_SvPrekrasch">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код способа прекращения по справочнику СИППД</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodStatus" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование способа прекращения по справочнику СИППД</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimStatus" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата прекращения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataPrekrasch" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:SvNovJuL">
        <div class="title marg-top">Сведения о юридическом лице, созданном на базе крестьянского (фермерского) хозяйства</div>
        <div>
          <xsl:apply-templates select="feipci_res:SvNovJuL">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvRegFSSType -->
  <xsl:template match="feipci_res:SvIP_SvRegFSS">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер в исполнительном органе Фонда социального страхования Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:RegNomFSS" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата регистрации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataReg" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код по справочнику СТОФСС</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodFSS" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование исполнительного органа Фонда социального страхования</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimFSS" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvRegIPType -->
  <xsl:template match="feipci_res:SvIP_SvRegIP">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:OGRNIP" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата присвоения ОГРНИП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataOGRNIP" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:RegNom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регистрационный номер, присвоенный до 1 января 2004 года</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:RegNom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:DataReg">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата регистрации до 1 января 2004 года</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:DataReg" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:NaimRO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование органа, зарегистрировавшего ИП или КФХ до 1 января 2004 года</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:NaimRO" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:SvKFKh">
        <div class="title marg-top">Сведения о крестьянском (фермерском) хозяйстве, созданном до 1 января 1995 года, содержащиеся в ЕГРЮЛ</div>
        <div>
          <xsl:apply-templates select="feipci_res:SvKFKh">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvRegOrgType -->
  <xsl:template match="feipci_res:SvIP_SvRegOrg">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа по справочнику СОНО</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodNO" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование регистрирующего (налогового) органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimNO" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:AdrRO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес регистрирующего органа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:AdrRO" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvRegPFType -->
  <xsl:template match="feipci_res:SvIP_SvRegPF">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер в территориальном органе Пенсионного фонда Российской Федерации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:RegNomPF" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата регистрации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataReg" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код по справочнику СТОПФ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodPF" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование территориального органа Пенсионного фонда</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimPF" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvRozhdType -->
  <xsl:template match="feipci_res:SvIP_SvRozhd">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата рождения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataRozhd" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:MestoRozhd">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Место рождения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:MestoRozhd" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:PrDataRozhd">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак полноты представляемой даты рождения физического лица, где: 1 – только год (сведения о месяце и дне в указанном месяце отсутствуют); 2 – только месяц и код (сведения о дне в указанном месяце отсутствуют); 3 – полная дата. Отсутствие указанного реквизита означает полную дату рождения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:PrDataRozhd" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvStatusType -->
  <xsl:template match="feipci_res:SvIP_SvStatus">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код статуса по справочнику СИПСТ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodStatus" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование статуса по справочнику СИПСТ (состояние)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimStatus" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:SvIsklIP">
        <div class="title marg-top">Сведения о решении о предстоящем исключении недействующего индивидуального предпринимателя из ЕГРИП и его публикации</div>
        <div>
          <xsl:apply-templates select="feipci_res:SvIsklIP">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIP_SvUchetNOType -->
  <xsl:template match="feipci_res:SvIP_SvUchetNO">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ИНН физического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:INN" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата постановки на учет в налоговом органе</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataPostUch" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа по справочнику СОУН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodNO" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование регистрирующего (налогового) органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimNO" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:UdLichnFLType -->
  <xsl:template match="feipci_res:SvIP_SvUdLichnFL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида документа по справочнику СПДУЛ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodVidDok" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimDok" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Серия и номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:SerNomDok" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:DataDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата выдачи</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:DataDok" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:VydDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Кем выдан</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="feipci_res:VydDok">
                <xsl:value-of select="." />
                <xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if>
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:KodVydDok">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код подразделения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:KodVydDok" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvZapEGRIPType -->
  <xsl:template match="feipci_res:SvIP_SvZapEGRIP">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:IdZap" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:Grip" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:DataZap" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:KodSPVZ" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:NaimVidZap" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:KodNO" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:NaimNO" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:SvedPredDoc">
            <xsl:apply-templates select="feipci_res:SvedPredDoc">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:SvSvid">
            <xsl:apply-templates select="feipci_res:SvSvid">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:GrnipDataIsprPred">
            <xsl:apply-templates select="feipci_res:GrnipDataIsprPred">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:GrnipDataNedPred">
            <xsl:apply-templates select="feipci_res:GrnipDataNedPred">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:SvStatusZap">
            <xsl:apply-templates select="feipci_res:SvStatusZap">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvIsklUL -->
  <xsl:template match="feipci_res:SvIsklIP">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата решения </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataResh" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер решения </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NomerResh" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата публикации решения </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataPublic" mode="russian_date" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:JornalNomer">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер журнала, в котором опубликовано решение</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:JornalNomer" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvKFKhType -->
  <xsl:template match="feipci_res:SvKFKh">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ОГРН юридического лица</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:OGRN" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feipci_res:NaimJuLPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvNovJuLType -->
  <xsl:template match="feipci_res:SvNovJuL">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Основной государственный регистрационный номер юридического лица, созданного на базе имущества крестьянского (фермерского) хозяйства</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:OGRN" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feipci_res:NaimJuLPoln">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvOKVEDType -->
  <xsl:template match="feipci_res:SvOKVEDDop">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:KodOKVED" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feipci_res:NaimOKVED">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:PrVersOKVED" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:GrnipDataIspr">
            <xsl:apply-templates select="feipci_res:GrnipDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvOKVEDType -->
  <xsl:template match="feipci_res:SvOKVEDOsn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код по Общероссийскому классификатору видов экономической деятельности</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodOKVED" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида деятельности по Общероссийскому классификатору видов экономической деятельности</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feipci_res:NaimOKVED">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:PrVersOKVED">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак версии Общероссийского классификатора видов экономической деятельности</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:PrVersOKVED" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvOKVEDOtchType -->
  <xsl:template match="feipci_res:SvOKVEDOtch">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:SvOKVEDOtchOsn">
        <div class="title marg-top">Сведения об основном виде деятельности отчетного типа</div>
        <div>
          <xsl:apply-templates select="feipci_res:SvOKVEDOtchOsn">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:SvOKVEDOtchDop">
        <div class="title marg-top">Сведения о дополнительном виде деятельности отчетного типа</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Код по Общероссийскому классификатору видов экономической деятельности</td>
              <td class="graphMain bordered">Наименование вида деятельности по Общероссийскому классификатору видов экономической деятельности</td>
              <td class="graphMain bordered">Доля кода по ОКВЭД отчетного типа в процентах</td>
              <td class="graphMain bordered">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</td>
              <td class="graphMain bordered">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</td>
            </tr>
            <xsl:for-each select="feipci_res:SvOKVEDOtchDop">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvOKVEDOtchDetaisType -->
  <xsl:template match="feipci_res:SvOKVEDOtchDop">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:KodOKVED" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="feipci_res:NaimOKVED">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:Procent" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:GrnipDataIspr">
            <xsl:apply-templates select="feipci_res:GrnipDataIspr">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvOKVEDOtchDetaisType -->
  <xsl:template match="feipci_res:SvOKVEDOtchOsn">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код по Общероссийскому классификатору видов экономической деятельности</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodOKVED" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование вида деятельности по Общероссийскому классификатору видов экономической деятельности</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feipci_res:NaimOKVED">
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
          <td class="annot graphMain" style="width:50%">Доля кода по ОКВЭД отчетного типа в процентах</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Procent" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvOxrOkrSrType -->
  <xsl:template match="feipci_res:SvOxrOkrSr">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvPriostLicType -->
  <xsl:template match="feipci_res:SvPriostLic">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата приостановления действия лицензии</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataPriostLic" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование лицензирующего органа, приостановившего действие лицензии</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="feipci_res:LicOrgPriostLic">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи об исправлении технической ошибки в указанных свесведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvRegSFRType -->
  <xsl:template match="feipci_res:SvRegSFR">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер страхователя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:RegNumSFR" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата постановки на учет в качестве страхователя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:DataReg" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код органа СФР</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:KodSFR" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование органа СФР</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:NaimSFR" />
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи об исправлении технической ошибки в указанных сведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvStatusZapType -->
  <xsl:template match="feipci_res:SvStatusZap">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:GrnipDataNed">
        <div class="title marg-top">ГРН и дата внесения записи, которой запись признана недействительной</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataNed">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН и дата записи, которой внесены исправления в связи с технической ошибкой</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Системный идентификатор записи</td>
              <td class="graphMain bordered">Государственный регистрационный номер записи</td>
              <td class="graphMain bordered">Дата внесения записи в ЕГРИП</td>
            </tr>
            <xsl:for-each select="feipci_res:GrnipDataIspr">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvSvidType -->
  <xsl:template match="feipci_res:SvSvid">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:Seria" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:Number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:DataVidSvid" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="feipci_res:GrnDataSvidNed">
            <xsl:apply-templates select="feipci_res:GrnDataSvidNed">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:Sv_IPType -->
  <xsl:template match="feipci_res:Sv_IP">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Пол, где: 1 - мужской; 2 - женский</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="feipci_res:SvIP_SvFL_Pol='1'">
                <xsl:text>мужской</xsl:text>
              </xsl:when>
              <xsl:when test="feipci_res:SvIP_SvFL_Pol='2'">
                <xsl:text>женский</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="feipci_res:SvIP_SvFL_Pol" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <xsl:if test="feipci_res:FIO_Rus">
        <div class="title marg-top">Фамилия, имя, отчество физического лица на русском языке</div>
        <div>
          <xsl:apply-templates select="feipci_res:FIO_Rus">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:FIO_Lat">
        <div class="title marg-top">Фамилия, имя, отчество физического лица с использованием букв латинского алфавита</div>
        <div>
          <xsl:apply-templates select="feipci_res:FIO_Lat">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipData">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи, содержащей указанные сведения</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipData">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="feipci_res:GrnipDataIspr">
        <div class="title marg-top">ГРН и дата внесения в ЕГРИП записи об исправлении технической ошибки в указанных свесведениях</div>
        <div>
          <xsl:apply-templates select="feipci_res:GrnipDataIspr">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:SvedPredDocType -->
  <xsl:template match="feipci_res:SvedPredDoc">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:NaimDoc" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:NomDoc" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:DateDoc" mode="russian_date" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimP100Type -->
  <xsl:template match="feipci_res:Ulica">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="feipci_res:Tip">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип элемента</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="feipci_res:Tip" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование элемента</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="feipci_res:Naim" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа feipci_res:TipNaimPType -->
  <xsl:template match="feipci_res:Zdanie">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:Tip" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="feipci_res:Naim" />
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
  <xsl:template match="//*[local-name()='FNSEGRIPClosedInfResponse']//*" priority="-1">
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