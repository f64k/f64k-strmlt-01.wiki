<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:srcdp="urn:customs.ru:Information:SQDocuments:SendRequestConfirmationDocumentsPack:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
  <!-- Шаблон для типа SendRequestConfirmationDocumentsPackType -->
  <xsl:template match="srcdp:SendRequestConfirmationDocumentsPack">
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
                    <b>Прием (доппредставление) запрашиваемых документов (информации) или уведомления о невозможности их предоставления при взаимодействии со СМЭВ</b>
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
          <xsl:if test="srcdp:OriginalSend">
            <div class="title marg-top">Сведения о запросе документов</div>
            <div>
              <xsl:apply-templates select="srcdp:OriginalSend">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="srcdp:Statement">
            <div class="title marg-top">Сведения об описи представляемых документов (уведомления невозможности предоставления) </div>
            <div>
              <xsl:apply-templates select="srcdp:Statement">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="srcdp:ClientOrganizationInfo">
            <div class="title marg-top">Лицо, направляющее заявление</div>
            <div>
              <xsl:apply-templates select="srcdp:ClientOrganizationInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Признак пакета передаваемых документов:
								1 – Опись
								2 – Уведомление</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="srcdp:DocumentPackCompleted" mode="translate_number" />
              </td>
            </tr>
          </table>
          <xsl:if test="srcdp:ConfirmationDocument">
            <div class="title marg-top">Сведения о представляемых (о невозможных к представлению) документах</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Порядковый номер запрашиваемого документа из запроса документов</td>
                  <td class="graphMain bordered">Номер документа</td>
                  <td class="graphMain bordered">Дата документа</td>
                  <td class="graphMain bordered">Дата начала периода документа</td>
                  <td class="graphMain bordered">Дата окончания периода документа</td>
                  <td class="graphMain bordered">Код типа документа</td>
                  <td class="graphMain bordered">Тип документа</td>
                  <td class="graphMain bordered">Дополнительное описание документа</td>
                  <td class="graphMain bordered">Код причины невозможности предоставления документа</td>
                  <td class="graphMain bordered">Причина невозможности предоставления документа</td>
                  <td class="graphMain bordered">Обоснование причины невозможности предоставления документа</td>
                  <td class="graphMain bordered">Сведения о файлах представляемых документов</td>
                </tr>
                <xsl:for-each select="srcdp:ConfirmationDocument">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="srcdp:Info">
            <div class="title marg-top">Сведения о представляемой (о невозможной к представлению) информации (сведений)</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Порядковый номер запрашиваемой информации (сведений) из запроса документов</td>
                  <td class="graphMain bordered">Дата начала периода информации (сведений)</td>
                  <td class="graphMain bordered">Дата окончания периода информации (сведений)</td>
                  <td class="graphMain bordered">Код типа информации (сведений)</td>
                  <td class="graphMain bordered">Тип информации (сведений)</td>
                  <td class="graphMain bordered">Дополнительное описание информации (сведений)</td>
                  <td class="graphMain bordered">Код причины невозможности предоставления документа</td>
                  <td class="graphMain bordered">Причина невозможности предоставления документа</td>
                  <td class="graphMain bordered">Обоснование причин продления срока подтверждающих документов (копий документов) и информации</td>
                  <td class="graphMain bordered">Сведения о файлах представляемой информации (сведений)</td>
                </tr>
                <xsl:for-each select="srcdp:Info">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="srcdp:ClientExecutorInfo">
            <div class="title marg-top">Представитель Лица, подготовивший опись, уведомление (исполнитель)</div>
            <div>
              <xsl:apply-templates select="srcdp:ClientExecutorInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="srcdp:ClientSignerInfo">
            <div class="title marg-top">Уполномоченный представитель Лица, подписавший заявление (подписант)</div>
            <div>
              <xsl:apply-templates select="srcdp:ClientSignerInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="srcdp:Files">
            <div class="title marg-top">Сведения о передаваемом файле описи (уведомления)</div>
            <div>
              <xsl:apply-templates select="srcdp:Files">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа srcdp:ClientExecutorInfoType -->
  <xsl:template match="srcdp:ClientExecutorInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:ClientExecutorLastName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:ClientExecutorFirstName" />
          </td>
        </tr>
      </table>
      <xsl:if test="srcdp:ClientExecutorMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:ClientExecutorMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Контактный телефон (с кодом города)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:ClientExecutorPhone" />
          </td>
        </tr>
      </table>
      <xsl:if test="srcdp:ClientExecutorMail">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес электронной почты </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:ClientExecutorMail" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:ClientOrganizationInfoType -->
  <xsl:template match="srcdp:ClientOrganizationInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Сокращенное наименование организации (в случае ЮЛ) или ФИО (в случае ИП))</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:Name" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ИНН</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:INN" />
          </td>
        </tr>
      </table>
      <xsl:if test="srcdp:KPP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">КПП</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:KPP" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:OGRN" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:ClientSignerInfoType -->
  <xsl:template match="srcdp:ClientSignerInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:ClientSignerLastName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:ClientSignerFirstName" />
          </td>
        </tr>
      </table>
      <xsl:if test="srcdp:ClientSignerMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:ClientSignerMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Должность</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:ClientSignerFunction" />
          </td>
        </tr>
      </table>
      <xsl:if test="srcdp:CredDocument">
        <div class="title marg-top">Сведения о документе, подтверждающим полномочия подписанта (доверенность)</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Порядковый номер файла доверенности</td>
              <td class="graphMain bordered">Файл образа доверенности</td>
              <td class="graphMain bordered">Файл-подписи образа доверенности</td>
            </tr>
            <xsl:for-each select="srcdp:CredDocument">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:ConfirmationDocumentType -->
  <xsl:template match="srcdp:ConfirmationDocument">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentID" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentNum" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentDate" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentDateStart" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentDateEnd" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentTypeCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentType" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="srcdp:DocumentDescription">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentDeclineCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentDecline" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="srcdp:CommentDecline">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="srcdp:ProvingDocs">
            <xsl:apply-templates select="srcdp:ProvingDocs">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:CredDocumentType -->
  <xsl:template match="srcdp:CredDocument">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:CredDocumentPathID" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:CredDocument">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:CredSignature">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон с дублирующимся match закомментирован -->
  <!--
<xsl:template match="srcdp:CredDocument">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><xsl:if test="srcdp:FileName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Имя (идентификатор) файла вложения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="srcdp:FileName" /></td></tr></table></xsl:if><xsl:if test="srcdp:FileType" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Тип (формат) файла вложения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="srcdp:FileType" /></td></tr></table></xsl:if><xsl:if test="srcdp:IsZipped" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Признак, упакован ли файл в zip-архив</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="srcdp:IsZipped='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><table><tr><td class="annot graphMain" style="width:50%">Данные файла в кодировке BASE64</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="srcdp:FileData1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table></div></xsl:template>
-->
  <!-- Шаблон для типа srcdp:FileType -->
  <xsl:template match="srcdp:CredSignature">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="srcdp:FileName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя (идентификатор) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:FileType">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип (формат) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileType" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:IsZipped">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак, упакован ли файл в zip-архив</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="srcdp:IsZipped='true'">
                  <xsl:text>есть</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:text>нет</xsl:text>
                </xsl:otherwise>
              </xsl:choose>
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Данные файла в кодировке BASE64</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:FileData1" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:FileType -->
  <xsl:template match="srcdp:Document">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="srcdp:FileName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя (идентификатор) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:FileType">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип (формат) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileType" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:IsZipped">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак, упакован ли файл в zip-архив</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="srcdp:IsZipped='true'">
                  <xsl:text>есть</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:text>нет</xsl:text>
                </xsl:otherwise>
              </xsl:choose>
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Данные файла в кодировке BASE64</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:FileData1" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:FilesType -->
  <xsl:template match="srcdp:Files">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="srcdp:FilesDocument">
        <div class="title marg-top">Файл с образом описи (уведомления)</div>
        <div>
          <xsl:apply-templates select="srcdp:FilesDocument">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="srcdp:FilesSignature">
        <div class="title marg-top">Файл-подписи файла с образом  описи (уведомления)</div>
        <div>
          <xsl:apply-templates select="srcdp:FilesSignature">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:FileType -->
  <xsl:template match="srcdp:FilesDocument">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="srcdp:FileName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя (идентификатор) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:FileType">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип (формат) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileType" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:IsZipped">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак, упакован ли файл в zip-архив</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="srcdp:IsZipped='true'">
                  <xsl:text>есть</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:text>нет</xsl:text>
                </xsl:otherwise>
              </xsl:choose>
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Данные файла в кодировке BASE64</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:FileData1" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:FileType -->
  <xsl:template match="srcdp:FilesSignature">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="srcdp:FileName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя (идентификатор) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:FileType">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип (формат) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileType" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:IsZipped">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак, упакован ли файл в zip-архив</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="srcdp:IsZipped='true'">
                  <xsl:text>есть</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:text>нет</xsl:text>
                </xsl:otherwise>
              </xsl:choose>
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Данные файла в кодировке BASE64</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:FileData1" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:InfoType -->
  <xsl:template match="srcdp:Info">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:InfoID" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:InfoDateStart" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:InfoDateEnd" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:InfoTypeCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:InfoType" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="srcdp:InfoDescription">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentDeclineCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentDecline" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="srcdp:CommentDecline">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="srcdp:ProvingDocs">
            <xsl:apply-templates select="srcdp:ProvingDocs">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:OriginalSendType -->
  <xsl:template match="srcdp:OriginalSend">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор запроса</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:OriginalRequestID" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа, направившего запрос</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:AuthorityCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование таможенного органа, направившего запрос</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:AuthorityName" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:ProvingDocsType -->
  <xsl:template match="srcdp:ProvingDocs">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:DocumentPathID" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:Document">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="srcdp:Signature">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:FileType -->
  <xsl:template match="srcdp:Signature">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="srcdp:FileName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Имя (идентификатор) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:FileType">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Тип (формат) файла вложения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:FileType" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="srcdp:IsZipped">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак, упакован ли файл в zip-архив</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="srcdp:IsZipped='true'">
                  <xsl:text>есть</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:text>нет</xsl:text>
                </xsl:otherwise>
              </xsl:choose>
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Данные файла в кодировке BASE64</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:FileData1" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа srcdp:StatementType -->
  <xsl:template match="srcdp:Statement">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор описи (уведомления)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:RequestID" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата описи (уведомления)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="srcdp:SendTM" />
          </td>
        </tr>
      </table>
      <xsl:if test="srcdp:AuthorityRequestID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер описи (уведомления)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="srcdp:AuthorityRequestID" />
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
  <xsl:template match="//*[local-name()='SendRequestConfirmationDocumentsPack']//*" priority="-1">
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