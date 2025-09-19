<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentOfflineDetailsConfirm>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Customer Confirmation Details</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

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
					<Content><mba:out name="FirstName" object="cache"/> <mba:out name="MiddleName" object="cache"/> <mba:out name="LastName" object="cache"/></Content>
					<Style>BodytextCol2</Style>
				</Name>
			</List>
		</ComboList>
	</Combo1>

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
				<CustomerId>
					<Type>Display</Type>
					<Content><mba:out name="CustomerId" object="cache"/></Content>
					<Style>BodytextCol2</Style>
				</CustomerId>
			</List>
		</ComboList>
	</Combo2>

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
				<AccountNumber>
					<Type>Display</Type>
					<Content><mba:out name="AccountNumber" object="cache"/></Content>
					<Style>BodytextCol2</Style>
				</AccountNumber>
			</List>
		</ComboList>
	</Combo3>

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
					<Content><mba:out name="Gender" object="cache"/></Content>
					<Style>BodytextCol2</Style>
				</Gender>
			</List>
		</ComboList>
	</Combo4>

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
					<Content><mba:out name="DOB" object="cache"/></Content>
					<Style>BodytextCol2</Style>
				</DOB>
			</List>
		</ComboList>
	</Combo5>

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
				<MobileNumber>
					<Type>Display</Type>
					<Content><mba:out name="MobileNumber" object="cache"/></Content>
					<Style>BodytextCol2</Style>
				</MobileNumber>
			</List>
		</ComboList>
	</Combo6>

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
				<EmailId>
					<Type>Display</Type>
					<Content><mba:out name="EmailId" object="cache"/></Content>
					<Style>BodytextCol2</Style>
				</EmailId>
			</List>
		</ComboList>
	</Combo7>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Cancel</Value>
		<Style>selectButton</Style>
		<mba:choose>
			<mba:when test="${buildtype eq 'Pwd'}">
				<OnClick>SignOnRetRq_Pwd</OnClick>			
			</mba:when>
			<mba:otherwise>
				<OnClick>SignOnRetRq_OTP</OnClick>			
			</mba:otherwise>  
	    </mba:choose>   
 	</CancelRq>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>SelfEnrollmentOfflineDetailsConfirm</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentOfflineDetailsConfirm>
