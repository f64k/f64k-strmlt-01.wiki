<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:epres="urn:customs.ru:Information:CustomsDocuments:ExpertisePreResponse:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <!-- Шаблон для типа ExpertisePreResponseType -->
  <xsl:template match="epres:ExpertisePreResponse">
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
                  vertical-align:top;
                  padding-left: 3px;
                  padding-right: 3px;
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
                    <b>Ответ на предварительный запрос возможности проведения ЭИР</b>
                  </font>
                </td>
              </tr>
            </tbody>
          </table>
          <br />
          <!--table>
            <tr>
              <td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:value-of select="cat_ru:DocumentID" />
              </td>
            </tr>
          </table>
          <xsl:if test="cat_ru:RefDocumentID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="cat_ru:RefDocumentID" />
                </td>
              </tr>
            </table>
          </xsl:if-->
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата формирования ответа на предварительный запрос</td>
              <td class="value graphMain" style="width:50%">
                <xsl:call-template name="russian_date">
                  <xsl:with-param name="dateIn" select="epres:ExpertisePreResponseDate" />
                </xsl:call-template>
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Возможность проведения ЭИР подразделением ЦЭКТУ, в который поступил Предварительный запрос</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="epres:IsPossibleExpertise='1'">
                    <xsl:text>Полностью возможно</xsl:text>
                  </xsl:when>
                  <xsl:when test="epres:IsPossibleExpertise='2'">
                    <xsl:text>Полностью невозможно</xsl:text>
                  </xsl:when>
                  <xsl:when test="epres:IsPossibleExpertise='3'">
                    <xsl:text>Частично невозможно</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="epres:IsPossibleExpertise" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <xsl:if test="epres:IsNotPossibleReason">
            <table>
              <tr>
                <td class="annot graphMain" style="width:100%">Причины невозможности проведения ЭИР в ЦЭКТУ в целом либо по части вопросов, поставленных перед экспертом:</td>
              </tr>
              <tr>
                <td class="graphMain value" style="width:100%">
                  <xsl:for-each select="epres:IsNotPossibleReason">
                    <xsl:value-of select="." />
                    <!--xsl:if test="position()!=last()">
                      <xsl:text>, </xsl:text>
                    </xsl:if-->
                  </xsl:for-each>
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="epres:IsPossibleOtherCEKTUDivision">
            <div class="title marg-top">Возможность проведения ЭИР другим подразделением ЦЭКТУ</div>
            <div>
              <xsl:apply-templates select="epres:IsPossibleOtherCEKTUDivision">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата начала ЭИР</td>
              <td class="value graphMain" style="width:50%">
                <xsl:call-template name="russian_date">
                  <xsl:with-param name="dateIn" select="epres:BeginDate" />
                </xsl:call-template>
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата окончания ЭИР</td>
              <td class="value graphMain" style="width:50%">
                <xsl:call-template name="russian_date">
                  <xsl:with-param name="dateIn" select="epres:EndDate" />
                </xsl:call-template>
              </td>
            </tr>
          </table>
          <xsl:if test="epres:Question">
			  <xsl:if test="epres:Question/epres:TypeQuestion = '1'">
				<div class="title marg-top">Вопросы, не входящие в компетенцию эксперта:</div>
				<table class="bordered">
				  <tbody>
					<tr class="title">
					  <td class="graphMain bordered" width="16%">№ п/п вопроса в предварительном запросе</td>
					  <td class="graphMain bordered" width="42%">Текст вопроса</td>
					  <td class="graphMain bordered" width="42%">Причины</td>
					</tr>
					<xsl:for-each select="epres:Question[epres:TypeQuestion = '1']">
					  <xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w" />
					  </xsl:apply-templates>
					</xsl:for-each>
				  </tbody>
				</table>
			  </xsl:if>	
			  <xsl:if test="epres:Question/epres:TypeQuestion = '2'">
				<div class="title marg-top">Вопросы, сформулированные некорректно:</div>
				<table class="bordered">
				  <tbody>
					<tr class="title">
					  <td class="graphMain bordered" width="16%">№ п/п вопроса в предварительном запросе</td>
					  <td class="graphMain bordered" width="42%">Текст вопроса</td>
					  <td class="graphMain bordered" width="42%">Причины</td>
					</tr>
					<xsl:for-each select="epres:Question[epres:TypeQuestion = '2']">
					  <xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w" />
					  </xsl:apply-templates>
					</xsl:for-each>
				  </tbody>
				</table>
			  </xsl:if>	
          </xsl:if>
          <xsl:if test="epres:IsPossybleExpertiseOnlyPhoto">
            <div class="title marg-top">Ответ на вопрос о возможности проведения ЭИР на основании копий документов, электронных документов или фотоматериалов без представления объектов исследования</div>
            <div>
              <xsl:apply-templates select="epres:IsPossybleExpertiseOnlyPhoto">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="epres:IsPossibleGiveStudyObjects">
            <div class="title marg-top">Ответ на вопрос о возможности выезда Эксперта для осмотра объектов ЭИР по месту их хранения</div>
            <div>
              <xsl:apply-templates select="epres:IsPossibleGiveStudyObjects">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="epres:CEKTUPerson">
            <div class="title marg-top">Должностное лицо, сформировавшее ответ на Предварительный запрос</div>
            <div>
              <xsl:apply-templates select="epres:CEKTUPerson">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа epres:CEKTUDivisionInformationType -->
  <xsl:template match="epres:CEKTUDivision">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код подразделения ЦЭКТУ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="epres:CustomsCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование подразделения ЦЭКТУ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="epres:Name" />
          </td>
        </tr>
      </table>
      <xsl:if test="epres:Address">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес подразделения ЦЭКТУ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="epres:Address" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epres:CEKTUPersonType -->
  <xsl:template match="epres:CEKTUPerson">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="cat_ru:PersonSurname" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="cat_ru:PersonName" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:PersonMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="cat_ru:PersonMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PersonPost">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="cat_ru:PersonPost" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер служебного телефона</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="epres:Phone" />
          </td>
        </tr>
      </table>
      <xsl:if test="epres:CEKTUDivision">
        <div class="title marg-top">Подразделение ЦЭКТУ</div>
        <div>
          <xsl:apply-templates select="epres:CEKTUDivision">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epres:IsPossybleType -->
  <xsl:template match="epres:IsPossibleGiveStudyObjects">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Ответ на вопрос</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="epres:IsPossyble='true'">
                <xsl:text>ДА</xsl:text>
              </xsl:when>
              <xsl:when test="epres:IsPossyble='false'">
                <xsl:text>НЕТ</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="epres:IsPossyble" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <xsl:if test="epres:Reason">
        <table>
          <tr>
            <td class="annot graphMain" style="width:100%">Причины невозможности:</td>
          </tr>
          <tr>
            <td class="graphMain value" style="width:100%">
              <xsl:for-each select="epres:Reason">
                <xsl:value-of select="." />
                <!--xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if-->
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epres:IsPossibleOtherCEKTUDivisionType -->
  <xsl:template match="epres:IsPossibleOtherCEKTUDivision">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="epres:CEKTUDivision">
        <div class="title marg-top">Подразделение ЦЭКТУ, в котором возможно проведение ЭИР</div>
        <div>
          <xsl:apply-templates select="epres:CEKTUDivision">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:100%">Причины:</td>
        </tr>
        <tr>
          <td class="graphMain value" style="width:100%">
            <xsl:for-each select="epres:Reason">
              <xsl:value-of select="." />
              <!--xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if-->
            </xsl:for-each>
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epres:IsPossybleType -->
  <xsl:template match="epres:IsPossybleExpertiseOnlyPhoto">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Ответ на вопрос</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="epres:IsPossyble='true'">
                <xsl:text>да</xsl:text>
              </xsl:when>
              <xsl:when test="epres:IsPossyble='false'">
                <xsl:text>нет</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="epres:IsPossyble" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <xsl:if test="epres:Reason">
        <table>
          <tr>
            <td class="annot graphMain" style="width:100%">Причины невозможности:</td>
          </tr>
          <tr>
            <td class="graphMain value" style="width:100%">
              <xsl:for-each select="epres:Reason">
                <xsl:value-of select="." />
                <!--xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if-->
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epres:QuestionType -->
  <xsl:template match="epres:Question">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered" style="vertical-align: top;" align="center">
          <xsl:value-of select="epres:QuestionNumber" />
        </td>
        <td class="graphMain bordered" style="vertical-align: top;">
          <xsl:value-of select="epres:QuestionText" />
        </td>
        <td class="graphMain bordered" style="vertical-align: top;">
          <xsl:for-each select="epres:QuestionReason">
            <!--xsl:if test="position()!=1">
              <br />
            </xsl:if-->
            <xsl:value-of select="." />
          </xsl:for-each>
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
</xsl:stylesheet>