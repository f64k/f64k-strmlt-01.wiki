<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:ssrq="urn:customs.ru:Information:SQDocuments:SubscriptionServiceRequest:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0">
  <!-- Шаблон для типа SubscriptionServiceRequestType -->
  <xsl:template match="ssrq:SubscriptionServiceRequest">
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
                    <b>Запрос подписки на предоставление уведомлений</b>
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
              <td class="annot graphMain" style="width:50%">Идентификатор запроса</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="ssrq:MessageId" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата и время формирования сообщения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="ssrq:MessageTime" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">УРН участника-отправителя сообщения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="ssrq:SenderIdentifier" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Полномочие участника-отправителя сообщения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="ssrq:SenderRole" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Запрос на предоставление перечня доступных участнику вариантов уведомлений</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="ssrq:ExportSubscriptions='true' or ssrq:ExportSubscriptions='1'">
                    <xsl:text>ДА</xsl:text>
                  </xsl:when>
                  <xsl:when test="ssrq:ExportSubscriptions='false' or ssrq:ExportSubscriptions='0'">
                    <xsl:text>НЕТ</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="ssrq:ExportSubscriptions" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <xsl:if test="ssrq:CreateSubscription">
            <div class="title marg-top">Запрос на оформление подписки на предоставление уведомлений (или изменение, удаление подписки) с указанием значений параметров при необходимости</div>
            <div>
              <xsl:apply-templates select="ssrq:CreateSubscription">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="ssrq:ChangeSubscription">
            <div class="title marg-top">Запрос на изменение версии форматов направляемых уведомлений</div>
            <div>
              <xsl:apply-templates select="ssrq:ChangeSubscription">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа ssrq:CreateSubscriptionType -->
  <xsl:template match="ssrq:CreateSubscription">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Cтатус подписки к варианту уведомлений.
Возможные значения:
1 - новая подписка,
2 - изменение подписки,
3 - удаление подписки</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="ssrq:SubscriptionStatus='1'">
                <xsl:text>новая подписка</xsl:text>
              </xsl:when>
              <xsl:when test="ssrq:SubscriptionStatus='2'">
                <xsl:text>изменение подписки</xsl:text>
              </xsl:when>
              <xsl:when test="ssrq:SubscriptionStatus='3'">
                <xsl:text>удаление подписки</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="ssrq:SubscriptionStatus" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <xsl:if test="ssrq:RoutingCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код маршрутизации участника в ВС "Предоставление уведомлений по рассылке"</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="ssrq:RoutingCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код варианта уведомления. Указывается для новой подписки (для статуса подписки "1")</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="ssrq:SubscriptionCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор подписки, присвоенный в ГИС ГМП. Указывается при изменении или удалении подписки (статус подписки "2" или "3")</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="ssrq:SubscriptionIdentifier" />
          </td>
        </tr>
      </table>
      <xsl:if test="ssrq:SubscriptionParameters">
        <div class="title marg-top">Значения параметра (группы параметров) подписки</div>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Cтатус для обработки значения параметра (группы параметров) Возможные значения:
1 - новое значение,
2 - удаление значения</td>
              <td class="graphMain bordered">Идентификатор значения параметра (группы параметров)</td>
              <td class="graphMain bordered">Значение параметра</td>
            </tr>
            <xsl:for-each select="ssrq:SubscriptionParameters">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа ssrq:ChangeSubscriptionType -->
  <xsl:template match="ssrq:ChangeSubscription">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор подписки участника</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="ssrq:SubscriptionIdentifier" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код маршрутизации участника в ВС "Предоставление уведомлений по рассылке</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="ssrq:NoticeUri" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа ssrq:ParameterValueType -->
  <xsl:template match="ssrq:ParameterValue">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="ssrq:ParameterCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="ssrq:ParameterValueValue" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа ssrq:SubscriptionParametersType -->
  <xsl:template match="ssrq:SubscriptionParameters">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="ssrq:Status='1'">
              <xsl:text>новое значение</xsl:text>
            </xsl:when>
            <xsl:when test="ssrq:Status='2'">
              <xsl:text>удаление значения</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="ssrq:Status" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="ssrq:ParameterId" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="ssrq:ParameterValue">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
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
  <xsl:template match="//*[local-name()='SubscriptionServiceRequest']//*" priority="-1">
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