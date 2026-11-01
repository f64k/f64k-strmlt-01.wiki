<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:srte="urn:customs.ru:Information:SQDocuments:SendRequestTermExtension:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
  <!-- Шаблон для типа SendRequestTermExtensionType -->
  <xsl:template match="srte:SendRequestTermExtension">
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
                    <b>Заявление на изменение срока представления документов (информации) при взаимодействии со СМЭВ</b>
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
          <xsl:if test="srte:OriginalSend">
            <div class="title marg-top">Сведения о запросе документов</div>
            <div>
              <xsl:apply-templates select="srte:OriginalSend">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="srte:Statement">
            <div class="title marg-top">Сведения о заявлении</div>
            <div>
              <xsl:apply-templates select="srte:Statement">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="srte:ClientOrganizationInfo">
            <div class="title marg-top">Лицо, направляющее заявление</div>
            <div>
              <xsl:apply-templates select="srte:ClientOrganizationInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Количество рабочих дней, на которое запрашивается продление срока (1-7)</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="srte:AddTerm" mode="translate_number" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код причины невозможности предоставления документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="srte:DocumentDeclineCode" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Причина невозможности предоставления документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="srte:DocumentDecline" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Обоснование причин продления срока подтверждающих документов (копий документов) и информации</td>
              <td class="graphMain value" style="width:50%">
                <xsl:for-each select="srte:CommentDecline">
                  <xsl:value-of select="." />
                  <xsl:if test="position()!=last()">
                    <xsl:text>, </xsl:text>
                  </xsl:if>
                </xsl:for-each>
              </td>
            </tr>
          </table>
          <xsl:if test="srte:ClientExecutorInfo">
            <div class="title marg-top">Представитель Лица, подготовивший заявление (исполнитель)</div>
            <div>
              <xsl:apply-templates select="srte:ClientExecutorInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="srte:ClientSignerInfo">
            <div class="title marg-top">Уполномоченный представитель Лица, подписавший заявление (подписант)</div>
            <div>
              <xsl:apply-templates select="srte:ClientSignerInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="srte:Files">
            <div class="title marg-top">Сведения о передаваемом файле заявления</div>
            <div>
              <xsl:apply-templates select="srte:Files">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="srte:ProvingDocs">
            <div class="title marg-top">Сведения о файлах дополнительных документов, подтверждающих обоснованность продление срока представления подтверждающих документов (копий документов) и информации (приложения)</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Порядковый номер файла приложения</td>
                  <td class="graphMain bordered">Код типа приложения (документа)</td>
                  <td class="graphMain bordered">Идентификатор файла на FTP СМЭВ образа приложения</td>
                  <td class="graphMain bordered">Идентификатор файла-подписи на FTP СМЭВ образа приложения</td>
                </tr>
                <xsl:for-each select="srte:ProvingDocs">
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
  <!-- Шаблон для типа srte:ClientExecutorInfoType -->
  <xsl:template match="srte:ClientExecutorInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:ClientExecutorLastName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:ClientExecutorFirstName" />
          </td>
        </tr>
      </table>
      <xsl:if test="srte:ClientExecutorMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srte:ClientExecutorMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Контактный телефон (с кодом города)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:ClientExecutorPhone" />
          </td>
        </tr>
      </table>
      <xsl:if test="srte:ClientExecutorMail">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес электронной почты </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srte:ClientExecutorMail" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srte:ClientOrganizationInfoType -->
  <xsl:template match="srte:ClientOrganizationInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Сокращенное наименование организации (в случае ЮЛ) или ФИО (в случае ИП))</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:Name" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ИНН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:INN" />
          </td>
        </tr>
      </table>
      <xsl:if test="srte:KPP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">КПП</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srte:KPP" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:OGRN" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srte:ClientSignerInfoType -->
  <xsl:template match="srte:ClientSignerInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:ClientSignerLastName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:ClientSignerFirstName" />
          </td>
        </tr>
      </table>
      <xsl:if test="srte:ClientSignerMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srte:ClientSignerMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Должность</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:ClientSignerFunction" />
          </td>
        </tr>
      </table>
      <xsl:if test="srte:CredDocument">
        <div class="title marg-top">Сведения о документе, подтверждающем полномочия подписанта (доверенность)</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Порядковый номер файла доверенности</td>
              <td class="graphMain bordered">Идентификатор файла на FTP СМЭВ образа доверенности</td>
              <td class="graphMain bordered">Идентификатор файла-подписи на FTP СМЭВ образа доверенности</td>
            </tr>
            <xsl:for-each select="srte:CredDocument">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srte:CredDocumentType -->
  <xsl:template match="srte:CredDocument">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srte:CredDocumentID" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srte:CredDocument" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srte:CredSignature" />
        </td>
      </tr>
    <!--/div-->
  </xsl:template>
  <!-- Шаблон для типа srte:FilesType -->
  <xsl:template match="srte:Files">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор файла на FTP СМЭВ с образом заявления</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:FilesDocumentPath" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор файла-подписи на FTP СМЭВ файла с образом заявления</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:FilesSignaturePath" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srte:OriginalSendType -->
  <xsl:template match="srte:OriginalSend">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор запроса</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:OriginalRequestID" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа, направившего запрос</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:AuthorityCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование таможенного органа, направившего запрос</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:AuthorityName" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srte:ProvingDocsType -->
  <xsl:template match="srte:ProvingDocs">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srte:DocumentPathID" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srte:DocumentTypeCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srte:Document" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srte:CredSignature" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srte:StatementType -->
  <xsl:template match="srte:Statement">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор заявления</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:RequestID" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата заявления</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srte:SendTM" />
          </td>
        </tr>
      </table>
      <xsl:if test="srte:AuthorityRequestID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер заявления</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srte:AuthorityRequestID" />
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
  <xsl:template match="//*[local-name()='SendRequestTermExtension']//*" priority="-1">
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