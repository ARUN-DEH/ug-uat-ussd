<%@ include file="CommonInclude.jsp" %>
<DeleteIMPSBeneficiarySuccess>
<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content><mba:out name="CURRENTPROFILELABEL" object="cache" /></Content>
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
				<CurrentProfileDisp><mba:out object="cache" name="USERALIASNAME"/></CurrentProfileDisp>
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
					<Type>Image</Type>
					<ImgSrc>backg20x20.png</ImgSrc>
					<AltText></AltText>
					<Style>backSuccessIcon</Style>
				</__BACK__>
			</List>
			
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Delete IMPS Beneficiary</Content>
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
	<LoanAc>
		<Type>HyperlinkDisplay</Type>
		<Content>IMPS</Content>
		<mba:url>IMPSMenu</mba:url>
		<Style>TabStyle</Style>
	</LoanAc>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</DeleteIMPSBeneficiarySuccess>