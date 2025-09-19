<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentOnlineDetails>
	<!-- <MCon_Ads name="ContextBasedAd_1" height="25" width="100"></MCon_Ads> -->
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Customer Self Enrollment Details</Content>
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

	<Title>
		<Type>Options</Type>
		<Title>Title</Title>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
				<!-- <Selected>1</Selected> -->
			</Option>
			<mba:out name="SALUTATIONS_LIST" object="cache"/>
		</Options>
	</Title>

	<FirstName>
		<Type>Text</Type>
		<Title>First Name</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</FirstName>

	<MiddleName>
		<Type>Text</Type>
		<Title>Middle Name</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</MiddleName>

	<LastName>
		<Type>Text</Type>
		<Title>Last Name</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</LastName>

	<CustomerId>
		<Type>Text</Type>
		<Title>Customer ID</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</CustomerId>

	<AccountNumber>
		<Type>Text</Type>
		<Title>Account No.</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</AccountNumber>

	<Gender>
		<Type>Options</Type>
		<Title>Gender</Title>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
				<!-- <Selected>1</Selected> -->
			</Option>
			<mba:out name="GENDER_LIST" object="cache"/>
		</Options>
	</Gender>
	
	<DOB>
		<Type>Text</Type>
		<Title>Date of Birth (DD/MM/YYYY)</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</DOB>

	<MobileNumber>
		<Type>Number</Type>
		<Title>Mobile Number</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</MobileNumber>

	<EmailId>
		<Type>Text</Type>
		<Title>Email ID</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</EmailId>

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
		<Content>SelfEnrollmentOnlineDetails</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentOnlineDetails>
