<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:epr="urn:customs.ru:Information:CustomsDocuments:ExpertisePreRequest:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <!-- Шаблон для типа ExpertisePreRequestType -->
  <xsl:template match="epr:ExpertisePreRequest">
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
                    <b>Предварительный запрос возможности проведения ЭИР</b>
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
              <td class="annot graphMain" style="width:50%">Дата формирования предварительного запроса</td>
              <td class="value graphMain" style="width:50%">
                <xsl:call-template name="russian_date">
                  <xsl:with-param name="dateIn" select="epr:ExpertisePreRequestDate" />
                </xsl:call-template>
              </td>
            </tr>
          </table>
          <xsl:if test="epr:CEKTUDivision">
            <div class="title marg-top">Подразделение ЦЭКТУ, где планируется проведение ЭИР</div>
            <div>
              <xsl:apply-templates select="epr:CEKTUDivision">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="epr:Initiator">
            <div class="title marg-top">Инициатор предварительного запроса</div>
            <div>
              <xsl:apply-templates select="epr:Initiator">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="epr:InspectorInfo">
            <div class="title marg-top">Должностное лицо таможенного органа, сформировавшее Предварительный запрос</div>
            <div>
              <xsl:apply-templates select="epr:InspectorInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="epr:TypeProcess">
            <div class="title marg-top">Тип процесса</div>
            <div>
              <xsl:apply-templates select="epr:TypeProcess">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Вид таможенной экспертизы</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="epr:CustomExpertiseKind=1">
                    <xsl:text>Первичная экспертиза</xsl:text>
                  </xsl:when>
                  <xsl:when test="epr:CustomExpertiseKind=2">
                    <xsl:text>Дополнительная экспертиза</xsl:text>
                  </xsl:when>
                  <xsl:when test="epr:CustomExpertiseKind=3">
                    <xsl:text>Повторная экспертиза</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="epr:CustomExpertiseKind" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <xsl:if test="epr:ExpertSummaryInfoType">
            <div class="title marg-top">Реквизиты заключения Эксперта по экспертизе, ранее проведенной в ЦЭКТУ в отношении данных объектов ЭИР</div>
            <div>
              <xsl:apply-templates select="epr:ExpertSummaryInfoType">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="epr:TypeCustomExpertise">
            <div class="title marg-top">Тип ЭИР</div>
            <div>
              <xsl:apply-templates select="epr:TypeCustomExpertise">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Предполагаемая дата начала ЭИР</td>
              <td class="value graphMain" style="width:50%">
                <xsl:call-template name="russian_date">
                  <xsl:with-param name="dateIn" select="epr:BeginDate" />
                </xsl:call-template>
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Предполагаемая дата окончания ЭИР</td>
              <td class="value graphMain" style="width:50%">
                <xsl:call-template name="russian_date">
                  <xsl:with-param name="dateIn" select="epr:EndDate" />
                </xsl:call-template>
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Описание объектов экспертизы</td>
              <td class="graphMain value" style="width:50%">
                <xsl:for-each select="epr:StudyObjectsDescriptions">
                  <xsl:value-of select="." />
                  <xsl:if test="position()!=last()">
                    <xsl:text>, </xsl:text>
                  </xsl:if>
                </xsl:for-each>
              </td>
            </tr>
          </table>
          <xsl:if test="epr:Question">
			<xsl:choose>
				<xsl:when test="count(epr:Question) = 1"><div class="title marg-top">Вопрос, поставленный перед экспертом (экспертами)</div></xsl:when>
				<xsl:otherwise><div class="title marg-top">Вопросы, поставленные перед экспертом (экспертами)</div></xsl:otherwise>
			</xsl:choose>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered" width="10%">№ п/п вопроса</td>
                  <td class="graphMain bordered" width="90%">Текст вопроса</td>
                </tr>
                <xsl:for-each select="epr:Question">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Есть вопрос о возможности проведения ЭИР на основании копий документов, электронных документов или фотоматериалов без представления объектов исследования</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="epr:IsPossybleExpertiseOnlyPhoto='true' or epr:IsPossybleExpertiseOnlyPhoto='1'">
                    <xsl:text>ДА</xsl:text>
                  </xsl:when>
                  <xsl:when test="epr:IsPossybleExpertiseOnlyPhoto='false' or epr:IsPossybleExpertiseOnlyPhoto='0'">
                    <xsl:text>НЕТ</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="epr:IsPossybleExpertiseOnlyPhoto" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Есть необходимость выезда Эксперта для осмотра объектов ЭИР по месту их хранения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="epr:IsPossibleGiveStudyObjects='true' or epr:IsPossibleGiveStudyObjects='1'">
                    <xsl:text>ДА</xsl:text>
                  </xsl:when>
                  <xsl:when test="epr:IsPossibleGiveStudyObjects='false' or epr:IsPossibleGiveStudyObjects='0'">
                    <xsl:text>НЕТ</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="epr:IsPossibleGiveStudyObjects" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <xsl:if test="epr:AddressStorageStudyObjects">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Адрес места хранения объектов ЭИР.</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="epr:AddressStorageStudyObjects" />
                </td>
              </tr>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа epr:CEKTUDivisionInformationType -->
  <xsl:template match="epr:CEKTUDivision">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код подразделения ЦЭКТУ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="epr:CustomsCode" />
          </td>
        </tr>
      </table>
      <xsl:if test="epr:Name">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование подразделения ЦЭКТУ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="epr:Name" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="epr:Address">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес подразделения ЦЭКТУ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="epr:Address" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:PersonBaseType -->
  <xsl:template match="epr:CustomsPerson">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:value-of select="cat_ru:PersonSurname" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="cat_ru:PersonName" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="cat_ru:PersonMiddleName" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="cat_ru:PersonPost" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epr:ExpertSummaryInfoType -->
  <xsl:template match="epr:ExpertSummaryInfoType">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="epr:CEKTUDivision">
        <div class="title marg-top">Информация о подразделении ЦЭКТУ, проводившем экспертизу</div>
        <div>
          <xsl:apply-templates select="epr:CEKTUDivision">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="epr:CustomsPerson">
        <xsl:choose>
			<xsl:when test="count(epr:CustomsPerson) = 1"><div class="title marg-top">Должностное лицо, проводившее экспертизу</div></xsl:when>
			<xsl:otherwise><div class="title marg-top">Должностные лица, проводившие экспертизу</div></xsl:otherwise>
		</xsl:choose>
        <table class="bordered">
          <tbody>
            <tr class="title">
              <td class="graphMain bordered">Фамилия</td>
              <td class="graphMain bordered">Имя</td>
              <td class="graphMain bordered">Отчество</td>
              <td class="graphMain bordered">Должность</td>
            </tr>
            <xsl:for-each select="epr:CustomsPerson">
              <xsl:apply-templates select=".">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </xsl:for-each>
          </tbody>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер заключения эксперта</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="epr:ExpertSummaryNumber" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата заключения эксперта</td>
          <td class="value graphMain" style="width:50%">
            <xsl:call-template name="russian_date">
              <xsl:with-param name="dateIn" select="epr:ExpertSummaryDate" />
            </xsl:call-template>
          </td>
        </tr>
      </table>
      <xsl:if test="epr:ExpertSummaryCity">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Город составления заключения эксперта</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="epr:ExpertSummaryCity" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epr:InitiatorType -->
  <xsl:template match="epr:Initiator">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="cat_ru:Code" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:OfficeName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование таможенного органа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="cat_ru:OfficeName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="epr:Address">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Адрес таможенного органа инициатора предварительного запроса</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="epr:Address" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epr:PersonType -->
  <xsl:template match="epr:InspectorInfo">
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
      <xsl:if test="epr:LNP">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ЛНП инспектора</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="epr:LNP" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер служебного телефона</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="epr:Phone" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epr:QuestionType -->
  <xsl:template match="epr:Question">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:value-of select="epr:QuestionNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="epr:QuestionText" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epr:TypeCustomExpertiseType -->
  <xsl:template match="epr:TypeCustomExpertise">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код типа ЭИР</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="epr:TypeCustomExpertiseCode=1">
                <xsl:text>товароведческая</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeCustomExpertiseCode=2">
                <xsl:text>материаловедческая</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeCustomExpertiseCode=3">
                <xsl:text>технологическая</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeCustomExpertiseCode=4">
                <xsl:text>криминалистическая</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeCustomExpertiseCode=5">
                <xsl:text>химическая</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeCustomExpertiseCode=6">
                <xsl:text>комплексная</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeCustomExpertiseCode=7">
                <xsl:text>подчерковедческая</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeCustomExpertiseCode=9">
                <xsl:text>иные виды экспертиз</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="epr:TypeCustomExpertiseCode" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <xsl:if test="epr:TypeCustomExpertiseText">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Иной тип экспертизы</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="epr:TypeCustomExpertiseText" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа epr:TypeProcessType -->
  <xsl:template match="epr:TypeProcess">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код типа процесса</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="epr:TypeProcessCode=1">
                <xsl:text>Дело об АП</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeProcessCode=2">
                <xsl:text>Сообщение о преступлении</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeProcessCode=3">
                <xsl:text>Уголовное дело</xsl:text>
              </xsl:when>
              <xsl:when test="epr:TypeProcessCode=9">
                <xsl:text>Иное</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="epr:TypeProcessCode" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <xsl:if test="epr:TypeProcessText">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Иной тип процесса</td>
            <td class="value graphMain" style="width:50%">
              <xsl:value-of select="epr:TypeProcessText" />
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
</xsl:stylesheet>