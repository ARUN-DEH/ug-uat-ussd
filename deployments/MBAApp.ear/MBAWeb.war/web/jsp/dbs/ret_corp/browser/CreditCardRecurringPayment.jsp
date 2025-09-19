<%@ include file="CommonInclude.jsp" %>
<CreditCardRecurringPayment>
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
			<mba:choose>
				<mba:when test="${USER_TYPE == '1'}">
					<List>
						<Step1>
							<Type>HyperlinkDisplay</Type>
							<Content>Step1</Content>
							<mba:url>Step_1</mba:url>
							<Style>breadcrumbTextLink</Style>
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
							<Style>breadcrumbActiveText</Style>
						</Step2>
					</List>
					<List>
						<Image2>
							<Type>Image</Type>
							<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
							<AltText>>></AltText>
							<Style>breadcrumbActiveText</Style>
						</Image2>
					</List>
					<List>
						<Step3>
							<Type>Display</Type>
							<Content>Step3</Content>
							<Style>breadcrumbText</Style>
						</Step3>
					</List>
				</mba:when>
				<mba:otherwise>
					<List>
						<Step1>
							<Type>HyperlinkDisplay</Type>
							<Content>Step1</Content>
							<mba:url>Step_2</mba:url>
							<Style>breadcrumbTextLink</Style>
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
							<Style>breadcrumbActiveText</Style>
						</Step2>
					</List>
					<List>
						<Image2>
							<Type>Image</Type>
							<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
							<AltText>>></AltText>
							<Style>breadcrumbActiveText</Style>
						</Image2>
					</List>
					<List>
						<Step3>
							<Type>Display</Type>
							<Content>Step3</Content>
							<Style>breadcrumbText</Style>
						</Step3>
					</List>
					<List>
						<Image2>
							<Type>Image</Type>
							<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
							<AltText>>></AltText>
							<Style>breadcrumbActiveText</Style>
						</Image2>
					</List>
					<List>
						<Step3>
							<Type>Display</Type>
							<Content>Step4</Content>
							<Style>breadcrumbText</Style>
						</Step3>
					</List>
				</mba:otherwise>
			</mba:choose>
		</ComboList>
	</Combo1>	

	<line7>
		<Type>LineBreak</Type>
	</line7>

	<REC_FREQ>
		<Type>Options</Type>
		<Title>Frequency</Title>
		<Style>Bodytext</Style>
		<Options>
			<mba:forEach items="${DDMF}" var="cocd" varStatus="position">
				<Option>
					<Content><mba:out value="${cocd.description}" /></Content>
					<Value>${cocd.code}</Value>
					<Selected><mba:if test="${position.index == '0'}">1</mba:if></Selected>
				</Option>
			</mba:forEach>
		</Options>
	</REC_FREQ>

	<Line3>
		<Type>LineBreak</Type>
	</Line3>

	<FREQ_IN_DAYS>
		<Type>Number</Type>
		<Title>Number of Days</Title>
		<Value></Value>
		<Size>5</Size>
		<Rqd>False</Rqd>
		<Style>Bodytext</Style>
	</FREQ_IN_DAYS>
	<New_Header1>
		<Type>Display</Type>
		<Content>(Please enter if the Frequency is Every 'N' Days)</Content>
		<Style>Bodytext</Style>
	</New_Header1>

	<Line4>
		<Type>LineBreak</Type>
	</Line4>

	<TOT_NO_INST>
		<Type>Number</Type>
		<Title>Number of Installments</Title>
		<Value></Value>
		<Size>5</Size>
		<Rqd>True</Rqd>
		<Style>Bodytext</Style>
	</TOT_NO_INST>

	<Line6>
		<Type>LineBreak</Type>
	</Line6>

	<HOLIDAY_CRITERIA>
		<Type>Options</Type>
		<Title>On Holiday</Title>
		<Style>Bodytext</Style>
		<Options>
			<mba:forEach items="${HOL}" var="cocd" varStatus="position">
				<Option>
					<Content><mba:out value="${cocd.description}" /></Content>
					<Value>${position.index}</Value>
					<Selected><mba:if test="${cocd.code == 'O'}">1</mba:if></Selected>
				</Option>
			</mba:forEach>
		</Options>
	</HOLIDAY_CRITERIA>

	<Line20>
		<Type>LineBreak</Type>
	</Line20>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<Line20>
		<Type>LineBreak</Type>
	</Line20>

	<UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session" /></Content>
	</UserType>
	
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>CreditCardSinglePaymentPreview</Content>
     </helpPage>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam />

</CreditCardRecurringPayment>