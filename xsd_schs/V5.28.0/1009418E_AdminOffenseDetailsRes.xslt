<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:aod="urn:customs.ru:Information:CustomsDocuments:AdminOffenseDetailsRes:5.25.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <!-- Шаблон для типа AdminOffenseDetailsResType -->
  <xsl:template match="aod:AdminOffenseDetailsRes">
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
                    <b>Предоставление сведений об административных правонарушениях</b>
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
          <xsl:if test="aod:AdmResponseData">
            <div class="title marg-top">Сведения об административных правонарушениях</div>
            <div>
              <xsl:for-each select="aod:AdmResponseData">
				  <xsl:if test="position()!=1"><br/></xsl:if>
				  <b><xsl:value-of select="position()" /></b>
				  <br/>
				  <xsl:apply-templates select=".">
					<xsl:with-param name="wdth" select="$w" />
				  </xsl:apply-templates>
              </xsl:for-each>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа aod:AdmResponseDataType -->
  <xsl:template match="aod:AdmResponseData">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="aod:SysRegionId">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регион которому принадлежит материал (код региона)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:SysRegionId" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:SysRegionName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регион которому принадлежит материал (наименование региона)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:SysRegionName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:UnicNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Уникальный номер карточки АПН</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:UnicNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:ExecutionState">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Состояние делопроизводства по нарушению (номер этапа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:ExecutionState" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:ExecutionStateName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Состояние делопроизводства по нарушению (наименование этапа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:ExecutionStateName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:StatesHistory">
        <div class="title marg-top">История состояний делопроизводства</div>
		<div>
			<xsl:for-each select="aod:StatesHistory">
			  <xsl:if test="position()!=1"><br/></xsl:if>
			  <xsl:apply-templates select=".">
				<xsl:with-param name="wdth" select="$w" />
			  </xsl:apply-templates>
			</xsl:for-each>
		</div>
      </xsl:if>
      <xsl:if test="aod:SuspendReason">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основание приостановления исполнительного производства (код)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:SuspendReason" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:SuspendReasonName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основание приостановления исполнительного производства (наименование)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:SuspendReasonName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:SuspendDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата приостановления производства по делу</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:SuspendDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:LicenseWithdrawalDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата изъятия ВУ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:LicenseWithdrawalDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:AccountType">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Вид учета</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:AccountType" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:AppealInfo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Информация по обжалованию</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:AppealInfo" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:SourceInfo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Откуда пришло дело</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:SourceInfo" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DestinationInfo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Куда направлено дело</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DestinationInfo" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DestinationDept">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Подразделение, куда направлено дело</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DestinationDept" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:UnifoId">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Идентификатор платежа в УНИФО</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:UnifoId" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:ReceiptNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер квитанции об оплате</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:ReceiptNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:BaseDocNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Документ-основание</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:BaseDocNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:PaymentInfo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Информация об оплате</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:PaymentInfo" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:PostIndex">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Почтовый индекс</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:PostIndex" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:KBK">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">КБК</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:KBK" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:MoreInfo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Доп.информация</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:MoreInfo" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Violation">
        <div class="title marg-top">Информация о нарушении</div>
		<div>
		  <xsl:apply-templates select="aod:Violation">
			<xsl:with-param name="wdth" select="$w" />
		  </xsl:apply-templates>
		</div>
      </xsl:if>
      <xsl:if test="aod:Intruder">
        <div class="title marg-top">Информация о нарушителе</div>
		<div>
		  <xsl:apply-templates select="aod:Intruder">
			<xsl:with-param name="wdth" select="$w" />
		  </xsl:apply-templates>
		</div>
      </xsl:if>
      <xsl:if test="aod:Vehicle">
        <div class="title marg-top">Информация о транспортном средстве</div>
		<div>
		  <xsl:apply-templates select="aod:Vehicle">
			<xsl:with-param name="wdth" select="$w" />
		  </xsl:apply-templates>
		</div>
      </xsl:if>
      <xsl:if test="aod:Decree">
        <div class="title marg-top">Информация о постановлении</div>
		<div>
		  <xsl:apply-templates select="aod:Decree">
			<xsl:with-param name="wdth" select="$w" />
		  </xsl:apply-templates>
		</div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа aod:DecreeType -->
  <xsl:template match="aod:Decree">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="aod:TypeCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип постановления (определения) (код типа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:TypeCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:TypeName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип постановления (определения) (наименование типа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:TypeName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:SerNum">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Серия и номер постановления</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:SerNum" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Date">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата вынесения постановления</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Date" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:WhoDecided">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Кем вынесено постановление</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:WhoDecided" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Department">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Подразделение ГИБДД, вынесшее постановление (код подразделения)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Department" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DepartmentName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Подразделение ГИБДД, вынесшее постановление (наименование подразделения)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DepartmentName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:InspectorId">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должностное лицо ГИБДД, вынесшее постановление (код сотрудника)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:InspectorId" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:InspectorName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должностное лицо ГИБДД, вынесшее постановление (ФИО сотрудника)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:InspectorName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DecisionTypeCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Вид административного наказания (код вида)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DecisionTypeCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DecisionTypeName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Вид административного наказания (наименование вида)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DecisionTypeName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Sum">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Размер штрафа (если применен)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Sum" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Deprivation">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Срок лишения права управления в мес. (если применен)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Deprivation" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:StopReason">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основание прекращения производства по делу (код статьи)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:StopReason" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:ReasonNum">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Основание прекращения производства по делу (номер статьи)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:ReasonNum" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:LawDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата вступления постановления в законную силу</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:LawDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:State">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Состояние исполнения постановления</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:State" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:EndDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата окончания исполнения постановления</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:EndDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:LawOrgan">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Кем вынесено постановление (судебный участок)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:LawOrgan" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:RefereePosition">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должность вынесшего постановление</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:RefereePosition" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:RefereeRank">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Звание вынесшего постановление</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:RefereeRank" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:RefereeName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ФИО вынесшего постановление</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:RefereeName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:UIN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">УИН</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:UIN" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа aod:IntruderType -->
  <xsl:template match="aod:Intruder">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="aod:DriveLicenseNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Серия и номер ВУ (временного разрешения) нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DriveLicenseNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Lastname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Фамилия нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Lastname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Firstname">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Firstname" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Middlename">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Middlename" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:BirthDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата рождения нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:BirthDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:BirthPlace">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Место рождения нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:BirthPlace" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:CitizenshipCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Гражданство нарушителя (код страны)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:CitizenshipCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:CitizenshipName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Гражданство нарушителя (наименование страны)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:CitizenshipName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Country">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Страна места регистрации (регистрации юридического лица) нарушителя (код страны)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Country" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:CountryName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Страна места регистрации (регистрации юридического лица) нарушителя (наименование страны)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:CountryName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Region">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регион места регистрации (код региона)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Region" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:RegionName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регион места регистрации (наименование региона)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:RegionName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:District">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Район места регистрации нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:District" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:PostCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код почтового отделения района места регистрации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:PostCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:City">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Населенный пункт места регистрации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:City" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:StreetHouse">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Название улицы и дома места регистрации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:StreetHouse" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Building">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Корпус места регистрации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Building" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Apartment">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Квартира места регистрации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Apartment" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Phone">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Телефон нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Phone" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:WorkPlace">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Место работы нарушителя</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:WorkPlace" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Subject">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Субъект правонарушения (код субъекта)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Subject" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:SubjectName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Субъект правонарушения (наименование субъекта)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:SubjectName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:KPP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">КПП</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:KPP" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа aod:StatesHistoryType -->
  <xsl:template match="aod:StatesHistory">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="aod:State">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Состояние делопроизводства по нарушению (номер этапа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:State" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:StateName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Состояние делопроизводства по нарушению (наименование этапа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:StateName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:BeginDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата начала состояния</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:BeginDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:EndDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата окончания состояния</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:EndDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа aod:VehicleType -->
  <xsl:template match="aod:Vehicle">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="aod:BrandModel">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Марка, модель ТС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:BrandModel" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:RegNo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Государственный регистрационный номер (ГРН)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:RegNo" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Category">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Категория ТС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Category" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:OwnerCategory">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Категория владельца (код категории)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:OwnerCategory" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:OwnerCategoryName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Категория владельца (наименование категории)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:OwnerCategoryName" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа aod:ViolationType -->
  <xsl:template match="aod:Violation">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="aod:DocType">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип первичного материала (код типа документа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DocType" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DocTypeName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип первичного материала (наименование типа документа)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DocTypeName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DocNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Серия и номер первичного материала</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DocNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DocDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата составления первичного материала</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DocDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DocPlace">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Место составления первичного материала</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DocPlace" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:BreachDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата нарушения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:BreachDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:BreachTime">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Время нарушения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="substring(aod:BreachTime, 1,8)" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:BreachPlace">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Место нарушения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:BreachPlace" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:CoordinateNorth">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Координаты места нарушения (сев.широта)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:CoordinateNorth" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:CoordinateEast">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Координаты места нарушения (вост.долгота)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:CoordinateEast" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:KoapText">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Статья КоАП и состав правонарушения (номер статьи)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:KoapText" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:KoapTextContent">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Статья КоАП и состав правонарушения (содержание статьи)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:KoapTextContent" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:Department">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Подразделение, выявившее нарушение (код подразделения)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:Department" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:DepartmentName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Подразделение, выявившее нарушение (наименование подразделения)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:DepartmentName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:OfficialCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должностное лицо, выявившее нарушение (код сотрудника)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:OfficialCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:OfficialFIO">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должностное лицо, выявившее нарушение (ФИО сотрудника)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:OfficialFIO" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:RegNumberFrom">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Серия и номер протокола, полученного из другого региона</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:RegNumberFrom" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:RegionWhere">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регион, куда отправлен протокол (код региона)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:RegionWhere" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:RegionWhereName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Регион, куда отправлен протокол (наименование региона)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:RegionWhereName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:NSN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наркотическое опьянение</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:NSN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="aod:NSA">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Промилле</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="aod:NSA" />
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
  <xsl:template match="//*[local-name()='AdminOffenseDetailsRes']//*" priority="-1">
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