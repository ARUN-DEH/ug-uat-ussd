<%@ include file="CommonInclude.jsp" %>
<OperativeRequestsLinkMenu>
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
					<BtnValue></BtnValue>
					<Value></Value>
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
					<BtnValue></BtnValue>
					<Value></Value>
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

	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>OperativeRequestsLinkMenu</Content>
     </helpPage>
     <c:set var="OAO_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_FLAG']}" />
     <c:set var="OA_OPEN"  value="${requestScope['UI_CACHE_MANAGER'].cache['OA_OPEN']}" />
     
     <c:set var="ODRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_FLAG']}" />
<c:set var="DEMAND_DRAFT"  value="${requestScope['UI_CACHE_MANAGER'].cache['DEMAND_DRAFT']}" />
  <c:if test="${OAO_FLAG=='1'}">
        <c:if test="${OA_OPEN=='Y'}">
	<MENU_ID id="RSREQ,CSREQ">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Open Operative Account</Content>
			<Style>MainMenuStyle</Style>
			<mba:url>OAO&amp;menuId=OAO</mba:url>
		</MBMenuList>
	</MENU_ID> 
 </c:if>
    </c:if>
    <c:if test="${ODRFlag=='1'}">
     <c:if test="${DEMAND_DRAFT=='Y'}">
    <MENU_ID id="RSREQ,CSREQ">
    		<MBMenuList>
    			<Type>HyperlinkDisplay</Type>
    			<Content>Request Demand Draft</Content>
    			<Style>MainMenuStyle</Style>
    			<mba:url>ODREQ&amp;menuId=ODREQ&amp;Lookuppage=New</mba:url>
    		</MBMenuList>
	</MENU_ID>
	</c:if>
    </c:if>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	
</OperativeRequestsLinkMenu>