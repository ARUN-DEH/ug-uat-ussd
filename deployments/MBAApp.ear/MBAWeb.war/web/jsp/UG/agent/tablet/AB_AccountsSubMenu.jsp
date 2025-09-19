<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_AccountsSubMenu" supportedorientation= "all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >
        
        <mba:set var="title"><fmt:message key="HomePage.Accounts"/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>
        
        	
        	<Panel id="LoginPanel" top="40%" left="12%" sepspacing="5" styleclass="rows2" >
            	
            	<mba:set var="checkMenu"><mbaParams:menuIdValue menuid="BALINQ"/></mba:set>
            	<mba:set var="checkMenu1"><mbaParams:menuIdValue menuid="MINIST"/></mba:set>
            	<mba:set var="checkMenu2"><mbaParams:menuIdValue menuid="30DAYST"/></mba:set>
            	
            	
            		  <mba:set var="leftPos" value="0"></mba:set>
		              <mba:set var="topPos" value="0"></mba:set>
		              <mba:set var="topCount" value="0"></mba:set>
			
			                  <mba:if test='${checkMenu eq "1"}'>
			                  <mba:menuAccess menuid="BALINQ">
			                   
            	
            	<Panel sepspacing="0" styleclass="PanelStyle_Myprofile12" top="${topPos}" left="${leftPos}">
               		<Button anchor="AB_AccountsBalanceEnquiry"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle1_submenu" type="button" value="account">
					</Button>
               		<Label id="HeaderLabel112" styleclass="PanelLabel">
				 	  <fmt:message key="Accounts.BalanceEnquiry"/>
               		</Label>
               		<Label id="HeaderLabel112" styleclass="PanelLabel_1">
			     	   <fmt:message key="Accounts.BalanceEnquiry.Sub"/>
               		</Label>
               		<Image id="Headerimage1" imagesrc="acc_bal_enquiry.png" umeenabled="false"  styleclass="Panel_logo"/>
            	</Panel>
                
                	<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
	            	<mba:set var="topCount" value="${topCount+1}"></mba:set>
                	</mba:menuAccess>
				</mba:if>
				
				<mba:if test='${checkMenu1 eq "1"}'>
			                  <mba:menuAccess menuid="MINIST">
			                   
                
                <Panel sepspacing="0" styleclass="PanelStyle_Myprofile12" top="${topPos}" left="${leftPos}">
                     <Button anchor="AB_AccountsMiniStatement"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle1_submenu" type="button" value="account">
	          		 </Button>
                     <Label id="HeaderLabel112" styleclass="PanelLabel">
					       <fmt:message key="Accounts.MiniStatement"/>
                      </Label>
                     <Label id="HeaderLabel112" styleclass="PanelLabel_1">
							<fmt:message key="Accounts.MiniStatement.Sub"/>
                     </Label>
                     <Image id="Headerimage1" imagesrc="acc_mini_state.png" umeenabled="false"  styleclass="Panel_logo"/>
            	</Panel>
            	
            		<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
	            	<mba:set var="topCount" value="${topCount+1}"></mba:set>
               	 	</mba:menuAccess>
				</mba:if>
				
				<mba:if test='${checkMenu2 eq "1"}'>
			            <mba:menuAccess menuid="30DAYST">
			          
                
                <Panel sepspacing="0" styleclass="PanelStyle_Myprofile12" top="${topPos}" left="${leftPos}">
                     <Button anchor="AB_Accounts30DayStatement"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle1_submenu" type="button" value="account">
	          		 </Button>
                     <Label id="HeaderLabel112" styleclass="PanelLabel">
					       <fmt:message key="Accounts.30DayStatement"/>
                      </Label>
                     <Label id="HeaderLabel112" styleclass="PanelLabel_1">
							<fmt:message key="Accounts.30DayStatement.Sub"/>
                     </Label>
                     <Image id="Headerimage1" imagesrc="acc_30_day_state.png" umeenabled="false"  styleclass="Panel_logo"/>
            	</Panel>
               
               		<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
	            	<mba:set var="topCount" value="${topCount+1}"></mba:set>
                	</mba:menuAccess>
				</mba:if>
               
		</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>
