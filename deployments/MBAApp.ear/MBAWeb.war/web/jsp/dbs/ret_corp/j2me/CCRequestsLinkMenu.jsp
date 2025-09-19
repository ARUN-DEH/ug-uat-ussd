<%@ include file="CommonInclude.jsp" %>
<CCRequestsLinkMenu>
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
      <Content>CCRequestsLinkMenu</Content>
     </helpPage>
<c:set var="applycc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_FLAG']}" />
<c:set var="apply_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['APPLY_CC']}" />
<c:set var="LCR_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCR_FLAG']}" />
<c:set var="LOST_CC"  value="${requestScope['UI_CACHE_MANAGER'].cache['LOST_CC']}" />
<c:set var="linkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCC_FLAG']}" />
<c:set var="link_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['LINK_CC']}" />
<c:set var="delinkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['DLC_FLAG']}" />
<c:set var="delink_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['DELINK_CC']}" />
<c:set var="ChangeLimtCC_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_FLAG']}" />
<c:set var="Limit_CC"  value="${requestScope['UI_CACHE_MANAGER'].cache['CHANGE_CC']}" />
    <c:if test="${applycc_flag=='1'}">
<c:if test="${apply_cc=='Y'}">
	<MENU_ID id="RSREQ,CSREQ">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Apply New Credit Card</Content>
			<Style>MainMenuStyle</Style>
			<URL>APPLYCC&amp;menuId=APLYCC</URL>
		</MBMenuList>
	</MENU_ID> 
 </c:if>
    </c:if>
    <c:if test="${LCR_FLAG=='1'}">
<c:if test="${LOST_CC=='Y'}">
    <MENU_ID id="RSREQ,CSREQ">
    		<MBMenuList>
    			<Type>HyperlinkDisplay</Type>
    			<Content>Report Lost Card</Content>
    			<Style>MainMenuStyle</Style>
    			<URL>ReportLostCard&amp;menuId=RLCRD</URL>
    		</MBMenuList>
	</MENU_ID>
	</c:if>
    </c:if>
   <c:if test="${linkcc_flag=='1'}">
<c:if test="${link_cc=='Y'}">
        <MENU_ID id="RSREQ,CSREQ">
        		<MBMenuList>
        			<Type>HyperlinkDisplay</Type>
        			<Content>Link Credit Card</Content>
        			<Style>MainMenuStyle</Style>
        			<URL>LCCREQ&amp;menuId=LCCREQ</URL>
        		</MBMenuList>
    	</MENU_ID>
    	</c:if>
    </c:if>
    <c:if test="${delinkcc_flag=='1'}">
<c:if test="${delink_cc=='Y'}">
            <MENU_ID id="RSREQ,CSREQ">
            		<MBMenuList>
            			<Type>HyperlinkDisplay</Type>
            			<Content>De-Link Credit Card</Content>
            			<Style>MainMenuStyle</Style>
            			<URL>DLCCREQ&amp;menuId=DLCCRE</URL>
            		</MBMenuList>
        	</MENU_ID>
        	</c:if>
    </c:if>
      <c:if test="${ChangeLimtCC_flag=='1'}">
<c:if test="${Limit_CC=='Y'}">
            <MENU_ID id="RSREQ,CSREQ">
            		<MBMenuList>
            			<Type>HyperlinkDisplay</Type>
            			<Content>Change Credit Card Limit</Content>
            			<Style>MainMenuStyle</Style>
            			<URL>CCLREQ&amp;menuId=CHCRDL</URL>
            		</MBMenuList>
        	</MENU_ID>
        	</c:if>
    </c:if>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	
</CCRequestsLinkMenu>