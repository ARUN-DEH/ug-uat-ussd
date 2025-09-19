<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentOnlineCredit>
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

	<CreditHeader>
		<Type>Display</Type>
		<Content>Please enter your Credit Card details</Content>
		<Style>Bodytext</Style>
	</CreditHeader>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CardNumberHeader>
		<Type>Display</Type>
		<Content>Card Number</Content>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</CardNumberHeader>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CardNumber>
		<Type>Combo</Type>
		<Content>Card Number</Content>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<CardNumber1>
					<Type>Number</Type>
					<Value></Value>
					<Size>4</Size>
					<Style>Bodytext</Style>
				</CardNumber1>
			</List>
			<List>
				<Space>
					<Type>Space</Type>
					<Value>&amp;#32;&amp;#45;&amp;#32;</Value>
				</Space>
			</List>
			<List>
				<CardNumber2>
					<Type>Number</Type>
					<Value></Value>
					<Size>4</Size>
					<Style>Bodytext</Style>
				</CardNumber2>
			</List>
			<List>
				<Space>
					<Type>Space</Type>
					<Value>&amp;#32;&amp;#45;&amp;#32;</Value>
				</Space>
			</List>
			<List>
				<CardNumber3>
					<Type>Number</Type>
					<Value></Value>
					<Size>4</Size>
					<Style>Bodytext</Style>
				</CardNumber3>
			</List>
			<List>
				<Space>
					<Type>Space</Type>
					<Value>&amp;#32;&amp;#45;&amp;#32;</Value>
				</Space>
			</List>
			<List>
				<CardNumber4>
					<Type>Number</Type>
					<Value></Value>
					<Size>4</Size>
					<Style>Bodytext</Style>
				</CardNumber4>
			</List>
		</ComboList>
	</CardNumber>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CardExpiryDate>
		<Type>Combo</Type>
		<Content>Card Number</Content>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<CardExpiryMonth>
					<Type>Options</Type>
					<Style>Bodytext</Style>
					<Rqd>True</Rqd>
					<Options>
						<Option>
							<Content>Month</Content>
							<Value>Month</Value>
							<Selected>1</Selected>
						</Option>
						<mba:out value="${CC_MONTH_LIST}"/>
					</Options>
				</CardExpiryMonth>
			</List>

			<List>
				<CardExpiryYear>
					<Type>Options</Type>
					<Style>Bodytext</Style>
					<Rqd>True</Rqd>
					<Options>
						<Option>
							<Content>Year</Content>
							<Value>Year</Value>
							<Selected>1</Selected>
						</Option>
						<mba:out value="${CC_YEAR_LIST}"/>
					</Options>
				</CardExpiryYear>
			</List>
		</ComboList>
	</CardExpiryDate>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<AtmPin>
		<Type>Number</Type>
		<Title>PIN</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</AtmPin>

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
		<Content>SelfEnrollmentOnlineCredit</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentOnlineCredit>
