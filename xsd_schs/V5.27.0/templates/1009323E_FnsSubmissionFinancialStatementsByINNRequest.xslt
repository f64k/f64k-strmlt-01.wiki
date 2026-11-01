<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:freq="urn:customs.ru:Information:SQDocuments:FnsSubmissionFinancialStatementsByINNRequest:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <!-- Шаблон для типа FnsSubmissionFinancialStatementsByINNRequestType -->
  <xsl:template match="freq:FnsSubmissionFinancialStatementsByINNRequest">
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
                    <b>Запрос на предоставление ФНС государственным органам бухгалтерской отчетности из ГИР БО по ИНН в электронной форме</b>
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
          <xsl:if test="freq:CriteriaList">
            <div class="title marg-top">Перечень критериев к запрашиваемой бухгалтерской финансовой отчетности</div>
            <div>
              <xsl:apply-templates select="freq:CriteriaList">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа freq:CriteriaListType -->
  <xsl:template match="freq:CriteriaList">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">ИНН организации (Строка 10 символов)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="freq:INN" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Отчетный год</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="freq:Year" />
          </td>
        </tr>
      </table>
      <xsl:if test="freq:NeedExplanation">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак необходимости представления пояснений к бухгалтерскому балансу и отчету о финансовых результатах</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="freq:NeedExplanation='true' or freq:NeedExplanation='1'">
                  <xsl:text>ДА</xsl:text>
                </xsl:when>
                <xsl:when test="freq:NeedExplanation='false' or freq:NeedExplanation='0'">
                  <xsl:text>НЕТ</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="freq:NeedExplanation" />
                </xsl:otherwise>
              </xsl:choose>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="freq:NeedAuditConclusion">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак необходимости представления Аудиторского заключения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="freq:NeedAuditConclusion='true' or freq:NeedAuditConclusion='1'">
                  <xsl:text>ДА</xsl:text>
                </xsl:when>
                <xsl:when test="freq:NeedAuditConclusion='false' or freq:NeedAuditConclusion='0'">
                  <xsl:text>НЕТ</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="freq:NeedAuditConclusion" />
                </xsl:otherwise>
              </xsl:choose>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="freq:NeedHistory">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Признак необходимости наличия историчности (корректировок отчетности за выбранный отчетный год)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:choose>
                <xsl:when test="freq:NeedHistory='true' or freq:NeedHistory='1'">
                  <xsl:text>ДА</xsl:text>
                </xsl:when>
                <xsl:when test="freq:NeedHistory='false' or freq:NeedHistory='0'">
                  <xsl:text>НЕТ</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="freq:NeedHistory" />
                </xsl:otherwise>
              </xsl:choose>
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
  <xsl:template match="//*[local-name()='FnsSubmissionFinancialStatementsByINNRequest']//*" priority="-1">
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