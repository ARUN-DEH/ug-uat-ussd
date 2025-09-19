<%@ include file="CommonInclude.jsp" %>
<OperativeAccountOpening_Success>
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
				<Step1>
					<Type>Display</Type>
					<Content>Open Operative Account</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			
			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue>Logout</BtnValue>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue>Home</BtnValue>
					<Value>Home</Value>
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
	
	<SUCMESSAGE>
		<Type>Display</Type>
		<Content>
				<mba:out name="SUCCESS_MESSAGE" object="cache" />
			</Content>
	</SUCMESSAGE>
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
	<MENU_ID id="RSREQ,CSREQ">
	<ButtonConfirm>
		<Type>HyperlinkDisplay</Type>
		<Content>Requests</Content>
		<Style>TabStyle</Style>
		<mba:url>newRequestsUrlRq</mba:url>		
	</ButtonConfirm>
	</MENU_ID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</OperativeAccountOpening_Success>