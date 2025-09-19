<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentOnlineOTP>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Authorization</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Name</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Name>
					<Type>Display</Type>
					<Content>
						<mba:out value="${USERDEATILSVO.firstName}"/>&amp;#32;
						<mba:out value="${USERDEATILSVO.middleName}"/>&amp;#32;
						<mba:out value="${USERDEATILSVO.lastName}"/>
					</Content>
					<Style>BodytextCol2</Style>
				</Name>
			</List>
		</ComboList>
	</Combo1>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Customer ID</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<CustomerID>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.customerId}"/></Content>
					<Style>BodytextCol2</Style>
				</CustomerID>
			</List>
		</ComboList>
	</Combo2>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo3>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<AccountNo>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.accountId}"/></Content>
					<Style>BodytextCol2</Style>
				</AccountNo>
			</List>
		</ComboList>
	</Combo3>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo4>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Gender</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Gender>
					<Type>Display</Type>
					<%-- <Content><mba:out value="${USERDEATILSVO.gender}"/></Content> --%>
					<mba:set var="male" value="M"></mba:set>
					<mba:set var="female" value="F"></mba:set>
					<Content>
						<mba:if test="${USERDEATILSVO.gender eq male}">
							Male
						</mba:if>
						<mba:if test="${USERDEATILSVO.gender eq female}">
							Female
						</mba:if>
					</Content>
					<Style>BodytextCol2</Style>
				</Gender>
			</List>
		</ComboList>
	</Combo4>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo5>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date of Birth</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<DOB>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.dob}"/></Content>
					<Style>BodytextCol2</Style>
				</DOB>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo6>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Mobile Number</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<MobileNo>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.mobileNumber}"/></Content>
					<Style>BodytextCol2</Style>
				</MobileNo>
			</List>
		</ComboList>
	</Combo6>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo7>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Email ID</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<EmailID>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.emailId}"/></Content>
					<Style>BodytextCol2</Style>
				</EmailID>
			</List>
		</ComboList>
	</Combo7>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<OTPHeader>
		<Type>Display</Type>
		<Content>If you have already received an OTP, please enter the OTP and Continue else please Generate OTP</Content>
		<Style>Bodytext</Style>
	</OTPHeader>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<OTPValue>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<OTP>
					<Type>Number</Type>
					<Title>SMS OTP</Title>
					<Value></Value>
					<Style>Bodytext</Style>
				</OTP>
			</List>
			<List>
				<BtnGenerateOTP>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Generate OTP</Value>
					<Style>selectButton</Style>
				</BtnGenerateOTP>
			</List>
		</ComboList>
	</OTPValue>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Cancel</Value>
		<Style>selectButton</Style>
	</CancelRq>

	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>SelfEnrollmentOnlineOTP</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentOnlineOTP>
