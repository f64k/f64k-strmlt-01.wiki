<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:mpi="urn:customs.ru:Information:ELSDocuments:ELSMoneyPledgeInfo:5.24.0">
  <!-- Шаблон для типа ELSMoneyPledgeInfoType -->
  <xsl:template match="mpi:ELSMoneyPledgeInfo">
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
                    <b>Сведения о состоянии денежного залога</b>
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
              <td class="annot graphMain" style="width:50%">Дата и время создания/изменения электронного документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="mpi:DocumentDateTime" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Номер версии документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="mpi:DocumentVersionNumber" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Признак тестового документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="mpi:IsTest='true' or mpi:IsTest='1'">
                    <xsl:text>ДА</xsl:text>
                  </xsl:when>
                  <xsl:when test="mpi:IsTest='false' or mpi:IsTest='0'">
                    <xsl:text>НЕТ</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="mpi:IsTest" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <xsl:if test="mpi:MoneyPledgeInfo">
            <div class="title marg-top">Сведения о денежном залоге</div>
            <div>
              <xsl:apply-templates select="mpi:MoneyPledgeInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа mpi:BaseDocumentType -->
  <xsl:template match="mpi:BaseDocument">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="mpi:DocumentName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="mpi:DocumentName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="mpi:DocumentNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="mpi:DocumentNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="mpi:DocumentDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="mpi:DocumentDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="mpi:BaseDocCustomsCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="mpi:BaseDocCustomsCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа mpi:DocumentType -->
  <xsl:template match="mpi:CustomsReceiptNumber">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="mpi:CustomsCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="mpi:RegistrationDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Порядковый номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="mpi:DocumentNumber" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа mpi:CustomsReceiptType -->
  <xsl:template match="mpi:MoneyPledgeInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="mpi:CustomsReceiptNumber">
        <div class="title marg-top">Номер ТР</div>
        <div>
          <xsl:apply-templates select="mpi:CustomsReceiptNumber">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="mpi:CustomsReceiptCurrencyCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код валюты</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="mpi:CustomsReceiptCurrencyCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="mpi:CustomsReceiptAmount">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Текущая  сумма остатка денежного залога по ТР. Остаток денежных средств в валюте  ТР без разбивки по КБК.</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="mpi:CustomsReceiptAmount" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="mpi:PostDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата изменения суммы остатка денежного залога по ТР</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="mpi:PostDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="mpi:BaseDocument">
        <div class="title marg-top">Документ - основание изменения суммы денежного залога по ТР</div>
        <div>
          <xsl:apply-templates select="mpi:BaseDocument">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="mpi:MoneyPledgeProvDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата предоставления денежного залога</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="mpi:MoneyPledgeProvDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="mpi:OperationType">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">1 - Получение сведений об оплаченной ТР из АИС «Ордер»; 2 - Аннулирование оплаченной ТР в АПС «Лицевые счета»; 3 - Списание невостребованного денежного залога; 4 - Исключение ТР из акта списания невостребованных денежных средств; 5 - Зачет залога в счет авансовых платежей; 6 - Отмена решения о зачете денежного залога в счет будущих платежей; 7 - Решение о зачете денежного залога в счет погашения задолженности; 8 - Отмена решения о зачете денежного залога в счет погашения задолженности; 9 - Зачет денежного залога в счет уплаты таможенных пошлин, налогов / погашения задолженности; 10 - Отмена решения о зачете денежного залога в счет исполнения обязанности по уплате таможенных пошлин, налогов; 11 - Решение о возврате денежного залога; 12 - Отмена решения о возврате денежного залога; 13 - Отказ в возврате денежного залога, поступивший из вышестоящего таможенного органа или МОУФК; 14 - Зачет залога в счет уплаты таможенных пошлин, налогов в государстве ТС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="mpi:OperationType='1'">
                  <xsl:text>Получение сведений об оплаченной ТР из АИС «Ордер»</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='2'">
                  <xsl:text>Аннулирование оплаченной ТР в АПС «Лицевые счета»</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='3'">
                  <xsl:text>Списание невостребованного денежного залога</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='4'">
                  <xsl:text>Исключение ТР из акта списания невостребованных денежных средств</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='5'">
                  <xsl:text>Зачет залога в счет авансовых платежей</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='6'">
                  <xsl:text>Отмена решения о зачете денежного залога в счет будущих платежей</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='7'">
                  <xsl:text>Решение о зачете денежного залога в счет погашения задолженности</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='8'">
                  <xsl:text>Отмена решения о зачете денежного залога в счет погашения задолженности</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='9'">
                  <xsl:text>Зачет денежного залога в счет уплаты таможенных пошлин</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='10'">
                  <xsl:text>Отмена решения о зачете денежного залога в счет исполнения обязанности по уплате таможенных пошлин</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='11'">
                  <xsl:text>Решение о возврате денежного залога</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='12'">
                  <xsl:text>Отмена решения о возврате денежного залога</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='13'">
                  <xsl:text>Отказ в возврате денежного залога</xsl:text>
                </xsl:when>
                <xsl:when test="mpi:OperationType='14'">
                  <xsl:text>Зачет залога в счет уплаты таможенных пошлин</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="mpi:OperationType" />
                </xsl:otherwise>
              </xsl:choose>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="mpi:OperationAmount">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Сумма операции</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="mpi:OperationAmount" mode="translate_number" />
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
  <xsl:template match="//*[local-name()='ELSMoneyPledgeInfo']//*" priority="-1">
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