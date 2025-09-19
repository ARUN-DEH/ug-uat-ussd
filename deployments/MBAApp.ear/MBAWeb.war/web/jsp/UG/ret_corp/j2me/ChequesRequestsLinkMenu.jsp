<%@ include file="CommonInclude.jsp" %>
<ChequesRequestsLinkMenu>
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
					<Type>Button</Type>
					<BtnValue>Back</BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Requests</Content>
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
			 <mba:Help/> 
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

	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>ChequesRequestsLinkMenu</Content>
     </helpPage>

	<MENU_ID id="RSREQ,CSREQ">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Chequebook request</Content>
			<Style>MainMenuStyle</Style>
			<mba:url>CHK&amp;menuId=CHK</mba:url>
		</MBMenuList>
	</MENU_ID> 
 
    <MENU_ID id="RSREQ,CSREQ">
    		<MBMenuList>
    			<Type>HyperlinkDisplay</Type>
    			<Content>Stop cheque</Content>
    			<Style>MainMenuStyle</Style>
    			<mba:url>SCR&amp;menuId=SCR</mba:url>
    		</MBMenuList>
	</MENU_ID>

        
    	
          
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	
</ChequesRequestsLinkMenu>