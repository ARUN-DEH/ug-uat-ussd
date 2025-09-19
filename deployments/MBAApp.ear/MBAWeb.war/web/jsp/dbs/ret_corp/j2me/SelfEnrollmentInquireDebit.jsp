<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentInquireDebit>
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
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

	<DebitHeader>
		<Type>Display</Type>
		<Content>Please enter your Debit Card details</Content>
		<Style>Bodytext</Style>
	</DebitHeader>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CardNumberHeader>
		<Type>Display</Type>
		<Content>Card Number</Content>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</CardNumberHeader>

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

	<CardName>
		<Type>Text</Type>
		<Title>Name on Card</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</CardName>

	<AtmPin>
		<Type>Number</Type>
		<Title>PIN</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</AtmPin>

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
		<Content>SelfEnrollmentInquireDebit</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentInquireDebit>
