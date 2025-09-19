<%@ include file="CommonInclude.jsp" %>
<ChequeImageInquiry>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>View Cheque Image</Name>
			<HeadIndicator>View Cheque Image</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>

			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink </Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink </Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>

			<mba:Help />

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<DisplayText>
		<Type>Display</Type>
		<Content>Account No.</Content>
		<Style>horizantal_full</Style>
	</DisplayText>

	<ACCOUNT_ID>
		<Type>Options</Type>
		<Style>horizantal_full</Style>
		<Options>
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				<Option>
					<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/> - ${accounts.accountNickName}</Content>
					<Value>${accounts.accountNumber}</Value>
					<Selected><mba:if test="${position.index == '0'}">1</mba:if></Selected>
				</Option>
			</mba:forEach>
		</Options>
	</ACCOUNT_ID>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<DisplayText>
		<Type>Display</Type>
		<Content>Cheque Number</Content>
		<Style>horizantal_full</Style>
	</DisplayText>
	
	<CHEQUE_NUMBER>
		<Type>Number</Type>
		<Rqd>True</Rqd>
		<Value></Value>
		<Style>horizantal_full</Style>
	</CHEQUE_NUMBER>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<BtnView>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>View</Value>
		<Style>ar_myFBSubmit</Style>
	</BtnView>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ChequeImage</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</ChequeImageInquiry>