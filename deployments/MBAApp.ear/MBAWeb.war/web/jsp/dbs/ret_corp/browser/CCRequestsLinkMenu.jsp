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
			<mba:url>APPLYCC&amp;menuId=APLYCC</mba:url>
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
    			<mba:url>ReportLostCard&amp;menuId=RLCRD</mba:url>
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
        			<mba:url>LCCREQ&amp;menuId=LCCREQ</mba:url>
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
            			<mba:url>DLCCREQ&amp;menuId=DLCCRE</mba:url>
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
            			<mba:url>CCLREQ&amp;menuId=CHCRDL</mba:url>
            		</MBMenuList>
        	</MENU_ID>
        	</c:if>
    </c:if>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	
</CCRequestsLinkMenu>