<%@ include file="CommonInclude.jsp" %>
<DepositRequestsLinkMenu>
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
      <Content>DepositRequestsLinkMenu</Content>
     </helpPage>
  <c:set var="FDRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_FLAG']}" />
  <c:set var="FDBFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_FLAG']}" />
  <c:set var="FDRenewal"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_RENEWAL']}" />
  <c:set var="FDBreak"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_BREAK']}" />
  <c:set var="FDOFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_FLAG']}" />
<c:set var="FDOpen"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_OPEN']}" />
  <c:if test="${FDOFlag=='1'}">
   <c:if test="${FDOpen=='Y'}">
	<MENU_ID id="RSREQ,CSREQ">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Open Fixed Deposit</Content>
			<Style>MainMenuStyle</Style>
			<URL>FDOPEN&amp;menuId=FDOPEN</URL>
		</MBMenuList>
	</MENU_ID> 
 </c:if>
    </c:if>
     <c:if test="${FDRFlag=='1'}">
   <c:if test="${FDRenewal=='Y'}">
    <MENU_ID id="RSREQ,CSREQ">
    		<MBMenuList>
    			<Type>HyperlinkDisplay</Type>
    			<Content>Renew Fixed Deposit</Content>
    			<Style>MainMenuStyle</Style>
    			<URL>FDRE&amp;menuId=FDRE</URL>
    		</MBMenuList>
	</MENU_ID>
	</c:if>
    </c:if>
     <c:if test="${FDBFlag=='1'}">
   <c:if test="${FDBreak=='Y'}">
        <MENU_ID id="RSREQ,CSREQ">
        		<MBMenuList>
        			<Type>HyperlinkDisplay</Type>
        			<Content>Break Fixed Deposit</Content>
        			<Style>MainMenuStyle</Style>
        			<URL>FDB&amp;menuId=FDB</URL>
        		</MBMenuList>
    	</MENU_ID>
    	</c:if>
    </c:if>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	
</DepositRequestsLinkMenu>