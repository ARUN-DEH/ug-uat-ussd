<%@ include file="CommonInclude.jsp" %>
<StopChequesSuccess>

	<%@ include file="CommonHeader.jsp" %>
	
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
					<Type>Image</Type>
					<ImgSrc>backg20x20.png</ImgSrc>
					<AltText></AltText>
					<Style>backSuccessIcon</Style>
				</__BACK__>
			</List>
			
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Stop Cheque</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			
			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>
      
      <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Header>
		<Type>Display</Type>
		<Content>
				<mba:out name="MESSAGE_DESCRIPTION" object="cache" />
			</Content>
	</Header>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value>successLinkBar</Value>
	</SampleDivStart>
	<message>
		<Type>Display</Type>
		<Content>You may like to browse other related services</Content>
	</message>
	<SampleDivEnd>
		<Type>DIVEnd</Type>
	</SampleDivEnd>
	<!--  <LoanAc>
		<Type>HyperlinkDisplay</Type>
		<Content>Requests</Content>
		<mba:url>newRequestsUrlRq</mba:url>
		<Style>TabStyle</Style>
	</LoanAc>-->
	<LoanAc> <!-- 1024 recon -->
		<Type>HyperlinkDisplay</Type>
		<Content>New Chequebook request</Content>
		<!--  <URL>CHK</URL>-->
		<mba:url>CHK&amp;menuId=CHK</mba:url>
		<Style>TabStyle</Style>
	</LoanAc>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
</StopChequesSuccess>