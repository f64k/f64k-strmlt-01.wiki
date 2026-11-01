<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:sripr="urn:customs.ru:Information:SQDocuments:SendResponseInfoProcessingResult:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
  <!-- Шаблон для типа SendResponseInfoProcessingResultType -->
  <xsl:template match="sripr:SendResponseInfoProcessingResult">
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
                    <b>Результат обработки заявления на изменение срока представления документов (информации)  / поступивших документов или уведомлений при взаимодействии со СМЭВ</b>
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
          <xsl:if test="sripr:OriginalSend">
            <div class="title marg-top">Сведения о запросе документов</div>
            <div>
              <xsl:apply-templates select="sripr:OriginalSend">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="sripr:Answer">
            <div class="title marg-top">Квитанция результатов обработки запроса / описи (уведомления) </div>
            <div>
              <xsl:apply-templates select="sripr:Answer">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="sripr:ClientOrganizationInfo">
            <div class="title marg-top">Лицо, направившее заявление / опись (уведомления)</div>
            <div>
              <xsl:apply-templates select="sripr:ClientOrganizationInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="sripr:AuthorityExecutorInfo">
            <div class="title marg-top">Должностное лицо таможенного органа, подготовившее решение (исполнитель)</div>
            <div>
              <xsl:apply-templates select="sripr:AuthorityExecutorInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="sripr:TermExtension">
            <div class="title marg-top">Решение о продлении срока представления документов </div>
            <div>
              <xsl:apply-templates select="sripr:TermExtension">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="sripr:AuthoritySigner">
            <div class="title marg-top">Должностное лицо таможенного органа, подписавшее решение (подписант)</div>
            <div>
              <xsl:apply-templates select="sripr:AuthoritySigner">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="sripr:FilesResult">
            <div class="title marg-top">Сведения о передаваемом файле квитанции</div>
            <div>
              <xsl:apply-templates select="sripr:FilesResult">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="sripr:Files">
            <div class="title marg-top">Сведения о передаваемом файле решения</div>
            <div>
              <xsl:apply-templates select="sripr:Files">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа sripr:AnswerType -->
  <xsl:template match="sripr:Answer">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата и время окончания обработки </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:SendTM" />
          </td>
        </tr>
      </table>
      <div class="title marg-top">Результат обработки </div>
      <table class="bordered">
        <tbody>
          <tr class="title">
            <td class="graphMain bordered">Код результата</td>
            <td class="graphMain bordered">Описание результата</td>
          </tr>
          <xsl:for-each select="sripr:Result">
            <xsl:apply-templates select=".">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:for-each>
        </tbody>
      </table>
      <xsl:if test="sripr:AnswerId">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Идентификатор квитанции </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="sripr:AnswerId" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="sripr:AnswerSendTM">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата квитанции</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="sripr:AnswerSendTM" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="sripr:AuthorityRequestID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер квитанции</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="sripr:AuthorityRequestID" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа sripr:AuthorityExecutorInfoType -->
  <xsl:template match="sripr:AuthorityExecutorInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:AuthorityExecutorLastName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:AuthorityExecutorFirstName" />
          </td>
        </tr>
      </table>
      <xsl:if test="sripr:AuthorityExecutorMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="sripr:AuthorityExecutorMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Контактный телефон (с кодом города)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:AuthorityExecutorPhone" />
          </td>
        </tr>
      </table>
      <xsl:if test="sripr:AuthorityExecutorMail">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес электронной почты </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="sripr:AuthorityExecutorMail" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа sripr:AuthoritySignerType -->
  <xsl:template match="sripr:AuthoritySigner">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:AuthoritySignerLastName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:AuthoritySignerFirstName" />
          </td>
        </tr>
      </table>
      <xsl:if test="sripr:AuthoritySignerrMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="sripr:AuthoritySignerrMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Должность</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:AuthoritySignerFunction" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа sripr:ClientOrganizationInfoType -->
  <xsl:template match="sripr:ClientOrganizationInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Сокращенное наименование организации (в случае ЮЛ) или ФИО (в случае ИП))</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:Name" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ИНН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:INN" />
          </td>
        </tr>
      </table>
      <xsl:if test="sripr:KPP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">КПП</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="sripr:KPP" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:OGRN" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа sripr:FilesType -->
  <xsl:template match="sripr:Files">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор файла на FTP СМЭВ с образом решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:FilesDocumentPath" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор файла-подписи на FTP СМЭВ с образом решения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:FilesSignaturePath" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа sripr:FilesResultType -->
  <xsl:template match="sripr:FilesResult">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор файла на FTP СМЭВ с образом квитанции</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:FilesResultDocumentPath" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор файла-подписи на FTP СМЭВ файла с образом квитанции</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:FilesResultSignaturePath" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа sripr:OriginalSendType -->
  <xsl:template match="sripr:OriginalSend">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор запроса</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:OriginalRequestID" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа, направившего запрос</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:AuthorityCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование таможенного органа, направившего запрос</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:AuthorityName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор обрабатываемого заявления / описи представляемых документов (уведомления невозможности предоставления) </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="sripr:StatementRequestID" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа sripr:ResultType -->
  <xsl:template match="sripr:Result">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="sripr:ResultCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="sripr:ResultDescription" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа sripr:TermExtensionType -->
  <xsl:template match="sripr:TermExtension">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Признак решения: 
0 – Продление срока одобрено
1 – Отказано в продлении срока
</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="sripr:IsTermExtensionUnApproved='true' or sripr:IsTermExtensionUnApproved='1'">
                <xsl:text>ДА</xsl:text>
              </xsl:when>
              <xsl:when test="sripr:IsTermExtensionUnApproved='false' or sripr:IsTermExtensionUnApproved='0'">
                <xsl:text>НЕТ</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="sripr:IsTermExtensionUnApproved" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <xsl:if test="sripr:AddTerm">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата, по которую (включено) продлен срок представления подтверждающих документов (копий документов) и информации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="sripr:AddTerm" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="sripr:RejectionReason">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Причина отказа в продлении срока</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="sripr:RejectionReason">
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
  <xsl:template match="//*[local-name()='SendResponseInfoProcessingResult']//*" priority="-1">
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