<%@ include file="CommonInclude.jsp" %>
<Gen_CreditCardPaymentInitiation>
	<JavaScriptFile>breadcrumb.js</JavaScriptFile>
	<mba:choose>
		<mba:when test="${USER_TYPE == 1}">
			<LoadScript>showHideBreadcrumb('FREQ_TYPE','Image2','Step3')</LoadScript>
		</mba:when>
		<mba:otherwise>
			<LoadScript>showHideBreadcrumb('FREQ_TYPE','Image3','Step4')</LoadScript>
		</mba:otherwise>
	</mba:choose>
	<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content>${CURRENTPROFILELABEL}</Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp>${USERALIASNAME}</CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
					<DisplayType>Submit</DisplayType>
				</__BACK__>
			</List>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Credit Card Payment</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Style>btnLogOut</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
					<DisplayType>Submit</DisplayType>
				</LogOut>
			</List>
			<mba:favorite/>
			<mba:Help/>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<ValidationEnabled>False</ValidationEnabled>
					<DisplayType>Submit</DisplayType>
				</__HOME__>
			</List>
		</ComboList>
	</Combo1>

	<line7>
		<Type>LineBreak</Type>
	</line7>
	
		<Combo1>
			<Type>Combo</Type>
			<Style>breadcrumbBar</Style>
			<ComboList>
				<List>
					<Step1>
						<Type>Display</Type>
						<Content>Step1</Content>
						<Style>breadcrumbActiveText</Style>
					</Step1>
				</List>
				<List>
					<Image1>
						<Type>Image</Type>
						<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
						<AltText>>></AltText>
						<Style>breadcrumbActiveText</Style>
					</Image1>
				</List>
				<List>
					<Step2>
						<Type>Display</Type>
						<Content>Step2</Content>
						<Style>breadcrumbText</Style>
					</Step2>
				</List>
				<List>
					<Image2>
						<Type>Image</Type>
						<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
						<AltText>>></AltText>
						<mba:choose>
							<mba:when test="${USER_TYPE == '2'}">
								<Style>breadcrumbActiveText</Style>
							</mba:when>
							<mba:otherwise>
								<Style>HideBreadcrumb</Style>
							</mba:otherwise>
						</mba:choose>
					</Image2>
				</List>
				<List>
					<Step3>
						<Type>Display</Type>
						<Content>Step3</Content>
						<mba:choose>
							<mba:when test="${USER_TYPE == '2'}">
								<Style>breadcrumbText</Style>
							</mba:when>
							<mba:otherwise>
								<Style>HideBreadcrumb</Style>
							</mba:otherwise>
						</mba:choose>
					</Step3>
				</List>
				<mba:choose>
					<mba:when test="${USER_TYPE == '2'}">
						<List>
							<Image3>
								<Type>Image</Type>
								<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
								<AltText>>></AltText>
								<Style>HideBreadcrumb</Style>
							</Image3>
						</List>
						<List>
							<Step4>
								<Type>Display</Type>
								<Content>Step4</Content>
								<Style>HideBreadcrumb</Style>
							</Step4>
						</List>
					</mba:when>
				</mba:choose>
			</ComboList>
		</Combo1>

	<line7>
		<Type>LineBreak</Type>
	</line7>

	<FREQ_DATA_TABLE border="0">
		<Type>Table</Type>
		<FREQ_DATA>
			<Type>CompDisplay</Type>
			<Column1>
				<FREQ_TYPE_DISPLAY>
					<Style>TableBodyText</Style>
					<Type>Display</Type>
					<Content>Frequency Type*</Content>
				</FREQ_TYPE_DISPLAY>
			</Column1>
			<Column2 colspan="2">
				<Style>Bodytext</Style>
				<FREQ_TYPE>
					<Type>RadioButton</Type>
					<mba:choose>
						<mba:when test="${USER_TYPE == 1}">
							<OnClick>showHideBreadcrumb('FREQ_TYPE','Image2','Step3')</OnClick>
						</mba:when>
						<mba:otherwise>
							<OnClick>showHideBreadcrumb('FREQ_TYPE','Image3','Step4')</OnClick>
						</mba:otherwise>
					</mba:choose>
					<Options>
						<mba:forEach items="${FRQT}" var="cocd">
							<Option>
								<Content>${cocd.description}</Content>
								<Value>${cocd.code}</Value>
								<Checked><mba:if test="${cocd.code == 'O'}">1</mba:if></Checked>
							</Option>
						</mba:forEach>
					</Options>
					<DisplayStyle>C</DisplayStyle>
				</FREQ_TYPE>
			</Column2>
		</FREQ_DATA>
	</FREQ_DATA_TABLE>

	<line7>
		<Type>LineBreak</Type>
	</line7>

	<DEBIT_ACCOUNT>
		<Type>Options</Type>
		<Title>From A/c No.</Title>
		<Style>Bodytext</Style>
		<Options>
			<mba:forEach items="${ValueObject1}" var="account" varStatus="position">
				<Option>
					<Content><mba:out value="${account.accountNumber}" entity="ACCOUNTID" /></Content>
					<Value>${position.index}</Value>
				</Option>
			</mba:forEach>
		</Options>
	</DEBIT_ACCOUNT>

	<line7>
		<Type>LineBreak</Type>
	</line7>

	<mba:choose>
		<mba:when test="${empty(ValueObject5)}">
			<CREDIT_ACCOUNT>
				<Type>Options</Type>
				<Title>To</Title>
				<Style>Bodytext</Style>
				<Options>
					<mba:forEach items="${ValueObject4}" var="creditCard" varStatus="position">
						<Option>
							<Content><mba:out value="${creditCard.cardNo}" entity="CREDITCARDNO" /></Content>
							<Value>${position.index}</Value>
						</Option>
					</mba:forEach>
				</Options>
			</CREDIT_ACCOUNT>
		</mba:when>
		<mba:otherwise>
			<ACT_INITOR_ID border="0">
				<Type>Table</Type>
				<ACT_INITOR_DATA>
					<Column1>
						<Header>
							<Style>TableBodyText</Style>
							<Type>Display</Type>
							<Content>To</Content>
						</Header>
					</Column1>
					<Column2 colspan="2">
						<Style>Bodytext</Style>
						<Acc>
							<Style>Bodytext</Style>
							<Type>Display</Type>
							<Content><mba:out value="${ValueObject5.cardNo}" entity="CREDITCARDNO" /></Content>
						</Acc>
					</Column2>
				</ACT_INITOR_DATA>
			</ACT_INITOR_ID>
		</mba:otherwise>
	</mba:choose>

	<line5>
		<Type>LineBreak</Type>
	</line5>

	<ENTRY_AMT>
		<Type>Number</Type>
		<Title>Amt. </Title>
		<Value>${ValueObject5.totalAmountDue}</Value>
		<Size>16</Size>
		<Rqd>True</Rqd>
		<Style>Bodytext</Style>
	</ENTRY_AMT>

	<Line4>
		<Type>LineBreak</Type>
	</Line4>

	<TXN_CRN>
		<Type>Options</Type>
		<Title>Currency </Title>
		<Style>Bodytext</Style>
		<Options>
			<mba:forEach items="${CRN}" var="cocd">
				<Option>
					<Content>${cocd.description}</Content>
					<Value>${cocd.code}</Value>
					<Selected><mba:if test="${cocd.code == PRPM_DATA['HOME_CUR_CODE']}">1</mba:if></Selected>
				</Option>
			</mba:forEach>
		</Options>
	</TXN_CRN>

	<Line4>
		<Type>LineBreak</Type>
	</Line4>
	
	<TXN_DATE>
		<Type>Text</Type>
		<Title>Txn. Date</Title>
		<Value><mba:currentDate /></Value>
		<Rqd>True</Rqd>
		<Style>Bodytext</Style>
	</TXN_DATE>

	<Disp>
		<Type>Display</Type>
		<Content><mba:out name="USER_DATE_FORMAT" object="cache" scope="session" /></Content>
		<Style>Bodytext</Style>
	</Disp>

	<Line3>
		<Type>LineBreak</Type>
	</Line3>

	<REMARKS>
		<Type>Text</Type>
		<Title>Remarks</Title>
		<Value></Value>
		<Size>25</Size>
		<Rqd>False</Rqd>
		<Style>Bodytext</Style>
	</REMARKS>

	<Line5>
		<Type>LineBreak</Type>
	</Line5>

	<UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session" /></Content>
	</UserType>
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>Gen_CreditCardPaymentInitiation</Content>
     </helpPage>

	<mba:choose>
		<mba:when test="${not empty(CREDIT_ACCOUNT)}">
			<CREDIT_ACCOUNT>
				<Type>HiddenDisplay</Type>
				<Content>${CREDIT_ACCOUNT}</Content>
			</CREDIT_ACCOUNT>
		</mba:when>
	</mba:choose>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam />

</Gen_CreditCardPaymentInitiation>