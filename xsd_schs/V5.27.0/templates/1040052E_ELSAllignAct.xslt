<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_crd="urn:customs.ru:CardCommonAggregateTypes:5.21.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:aa="urn:customs.ru:Information:ELSDocuments:ELSAllignAct:5.27.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
<xsl:decimal-format name="ruFormat" decimal-separator="," grouping-separator=" "/>

  <!-- Шаблон для типа ELSAllignActType -->
  <xsl:template match="aa:ELSAllignAct">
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
                    <b>Акт выверки расходования денежных средств, внесенных в качестве авансовых платежей</b>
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
                <xsl:apply-templates select="cat_crd:DocumentID" />
              </td>
            </tr>
          </table>
          <xsl:if test="cat_crd:RefDocumentID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="cat_crd:RefDocumentID" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата отчета</td>
              <td class="value graphMain" style="width:50%">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="aa:ReportDate" />
      </xsl:call-template>
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Начало запрашиваемого периода</td>
              <td class="value graphMain" style="width:50%">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="aa:PeriodBegin" />
      </xsl:call-template>
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Конец запрашиваемого периода</td>
              <td class="value graphMain" style="width:50%">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="aa:PeriodEnd" />
      </xsl:call-template>
              </td>
            </tr>
          </table>
          <xsl:if test="aa:AllignActReq">
            <div class="title marg-top">Запрос на предоставление акта выверки взаиморасчетов</div>
            <div>
              <xsl:apply-templates select="aa:AllignActReq">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Тип документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="aa:DocType='true' or aa:DocType='1'">
                    <xsl:text>Акт выверки</xsl:text>
                  </xsl:when>
                  <xsl:when test="aa:DocType='false' or aa:DocType='0'">
                    <xsl:text>Возражения на акт выверки</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="aa:DocType" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <xsl:if test="aa:Customs">
            <div class="title marg-top">Таможенный орган</div>
            <div>
              <xsl:apply-templates select="aa:Customs">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="aa:Payer">
            <div class="title marg-top">Лицо, внесшее авансовые платежи</div>
            <div>
              <xsl:apply-templates select="aa:Payer">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="aa:Allign">
            <div class="title marg-top">Выверка авансовых платежей</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Наименование документа</td>
                  <td class="graphMain bordered">Номер документа</td>
                  <td class="graphMain bordered">Дата документа</td>
                  <td class="graphMain bordered">Тип операции</td>
                  <td class="graphMain bordered">Данные таможенного органа</td>
                  <td class="graphMain bordered">Данные лица, внесшего авансовые платежи</td>
                  <td class="graphMain bordered">Расхождение</td>
                  <td class="graphMain bordered">Код вида таможенного платежа</td>
                  <td class="graphMain bordered">Код таможенного органа</td>
                </tr>
                <xsl:for-each select="aa:Allign">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="aa:Balance">
            <div class="title marg-top">Входящий остаток</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Данные</td>
                  <td class="graphMain bordered">Входящий остаток</td>
                  <td class="graphMain bordered">Поступило/зачтено за отчетный период</td>
                  <td class="graphMain bordered">Списано/возвращено за отчетный период</td>
                  <td class="graphMain bordered">Исходящий остаток</td>
                </tr>
                <xsl:for-each select="aa:Balance">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="aa:CustomSignature">
            <div class="title marg-top">Начальник (заместитель начальника) таможенного органа</div>
            <div>
              <xsl:apply-templates select="aa:CustomSignature">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="aa:PayerSignature">
            <div class="title marg-top">Лицо, внесшее авансовые платежи</div>
            <div>
              <xsl:apply-templates select="aa:PayerSignature">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="aa:AttachedDocuments">
            <div class="title marg-top">Перечень прилагаемых документов</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Наименование документа</td>
                  <td class="graphMain bordered">Номер документа</td>
                  <td class="graphMain bordered">Дата документа</td>
                  <td class="graphMain bordered">Код вида электронного документа (сведений)</td>
                  <td class="graphMain bordered">Идентификаторы, присвоенные документу (сведениям) при размещении в хранилище электронных документов</td>
                </tr>
                <xsl:for-each select="aa:AttachedDocuments">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа aa:AllignType -->
  <xsl:template match="aa:Allign">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PrDocumentName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PrDocumentNumber" />
        </td>
        <td class="graphMain bordered">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate" />
      </xsl:call-template>
        </td>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="aa:OperationType='true' or aa:OperationType='1'">
              <xsl:text>списание/возврат</xsl:text>
            </xsl:when>
            <xsl:when test="aa:OperationType='false' or aa:OperationType='0'">
              <xsl:text>поступление/зачет</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="aa:OperationType" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="format-number(aa:SumCustoms,'##0,00','ruFormat')" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="format-number(aa:SumPayer,'##0,00','ruFormat')" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="format-number(aa:Divergence,'##0,00','ruFormat')" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="aa:PaymentModeCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="aa:PrDocumentCustomCode" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:DocumentBaseType -->
  <xsl:template match="aa:AllignActReq">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="cat_ru:PrDocumentName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PrDocumentName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PrDocumentNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PrDocumentNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PrDocumentDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата документа</td>
            <td class="value graphMain" style="width:50%">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate" />
      </xsl:call-template>
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа aa:AttachedDocumentsType -->
  <xsl:template match="aa:AttachedDocuments">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PrDocumentName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PrDocumentNumber" />
        </td>
        <td class="graphMain bordered">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate" />
      </xsl:call-template>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="aa:EDocCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="aa:DocArchIdDetails">
            <xsl:apply-templates select="aa:DocArchIdDetails">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа aa:BalanceInfoType -->
  <xsl:template match="aa:Balance">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="aa:SideType='true' or aa:SideType='1'">
              <xsl:text>таможенного органа</xsl:text>
            </xsl:when>
            <xsl:when test="aa:SideType='false' or aa:SideType='0'">
              <xsl:text>лица, внесшего авансовые платежи</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="aa:SideType" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="format-number(aa:BalanceIn,'##0,00','ruFormat')" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="format-number(aa:Income,'##0,00','ruFormat')" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="format-number(aa:Outcome,'##0,00','ruFormat')" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="format-number(aa:BalanceOut,'##0,00','ruFormat')" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:PersonSignatureType -->
  <xsl:template match="aa:CustomSignature">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:PersonSurname" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:PersonName" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:PersonMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PersonMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PersonPost">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PersonPost" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:IssueDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата подписания</td>
            <td class="value graphMain" style="width:50%">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="cat_ru:IssueDate" />
      </xsl:call-template>
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:CustomsType -->
  <xsl:template match="aa:Customs">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:Code" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:OfficeName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование таможенного органа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:OfficeName" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа catESAD_cu:RFBasePresentedDocIDType -->
  <xsl:template match="aa:DocArchIdDetails">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="catESAD_cu:ElectronicDocumentID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Идентификатор документа, присвоенный информационной системой таможенных органов при представлении документа в электронном виде</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:ElectronicDocumentID" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:ElectronicArchID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Идентификатор хранилища электронных документов при представлении документа в электронном виде</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:ElectronicArchID" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="catESAD_cu:DocumentModeID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код вида представленного документа в соответствии с альбомом форматов электронных форм документов</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catESAD_cu:DocumentModeID" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_crd:OrganizationBaseType -->
  <xsl:template match="aa:Payer">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="cat_crd:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН - Индивидуальный номер налогоплательщика</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_crd:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_crd:KPP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">КПП - Код причины постановки на учет</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_crd:KPP" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_crd:OrganizationName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование организации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_crd:OrganizationName" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:PersonSignatureType -->
  <xsl:template match="aa:PayerSignature">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:PersonSurname" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:PersonName" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:PersonMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PersonMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PersonPost">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PersonPost" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:IssueDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата подписания</td>
            <td class="value graphMain" style="width:50%">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="cat_ru:IssueDate" />
      </xsl:call-template>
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
</xsl:stylesheet>