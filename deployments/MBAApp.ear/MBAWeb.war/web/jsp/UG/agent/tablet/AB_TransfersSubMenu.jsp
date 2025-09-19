<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_TransfersSubMenu" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >
        
	<mba:set var="title"><fmt:message key="HomePage.Transfers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
    	<jsp:param name="isSubMenu" value="Y" />
	</jsp:include>
        
        
    <Panel id="LoginPanel" top="40%" left="12%" sepspacing="5" styleclass="rows2" >

            	<mba:set var="checkMenu"><mbaParams:menuIdValue menuid="FT-S"/></mba:set>
            	<mba:set var="checkMenu1"><mbaParams:menuIdValue menuid="FT-IA"/></mba:set>
            	<mba:set var="checkMenu2"><mbaParams:menuIdValue menuid="FT-IB"/></mba:set>
            	
            	
            	<mba:set var="leftPos" value="0"></mba:set>
		        <mba:set var="topPos" value="0"></mba:set>
		        <mba:set var="topCount" value="0"></mba:set>
			
			    <mba:if test='${checkMenu eq "1"}'>
			    	<mba:menuAccess menuid="FT-S">
			                  
            	
            	<Panel sepspacing="0" styleclass="PanelStyle_Myprofile12" top="${topPos}" left="${leftPos}">
               		<Button anchor="AB_SelfFundTransfer"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle6_submenu" type="button" value="account">
          		 	</Button>
            		<Label id="HeaderLabel112" styleclass="PanelLabel">
					  	<fmt:message key="Transfer.SelfFundTransfer"/>
            		</Label>
              		<Label id="HeaderLabel112" styleclass="PanelLabel_1">
					  	<fmt:message key="Transfer.SelfFundTransfer.Sub"/>
           	 		</Label>                
           			<Image id="Headerimage1" imagesrc="trans_self.png" umeenabled="false"  styleclass="Panel_logo"/>
            	</Panel>
                
                	<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
	            	<mba:set var="topCount" value="${topCount+1}"></mba:set>
                </mba:menuAccess>
				</mba:if>
				
				<mba:if test='${checkMenu1 eq "1"}'>
			    <mba:menuAccess menuid="FT-IA">
                
                <Panel sepspacing="0" styleclass="PanelStyle_Myprofile12" top="${topPos}" left="${leftPos}">
                    	<Button anchor="AB_InterAccountTransfer"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle6_submenu" type="button" value="account">
	          		 	</Button>
	           			<Label id="HeaderLabel112" styleclass="PanelLabel">
							<fmt:message key="Transfer.InterAccountTransfer"/>
	            		</Label>
	            		<Label id="HeaderLabel112" styleclass="PanelLabel_1">
							<fmt:message key="Transfer.InterAccountTransfer.Sub"/>
	            		</Label>	        
	           			<Image id="Headerimage1" imagesrc="trans_inter_acc.png" umeenabled="false"  styleclass="Panel_logo"/>
				</Panel> 
                
                	<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
	            	<mba:set var="topCount" value="${topCount+1}"></mba:set>
                </mba:menuAccess>
				</mba:if>
				
				<mba:if test='${checkMenu2 eq "1"}'>
			    <mba:menuAccess menuid="FT-IB">
			           
			            
                <Panel sepspacing="0" styleclass="PanelStyle_Myprofile12" top="${topPos}" left="${leftPos}">
                     <Button anchor="AB_InterBankTransfer" id="ML_LOGIN_Button" styleclass="BlockButtonStyle6_submenu" type="button" value="account">
	          		 </Button>
	            	 <Label id="HeaderLabel112" styleclass="PanelLabel">
				     		<fmt:message key="Transfer.InterBankTransfer"/>
	            	 </Label>
	              	 <Label id="HeaderLabel112" styleclass="PanelLabel_1">
				     		<fmt:message key="Transfer.InterBankTransfer.Sub"/>
	            	</Label>
	           		<Image id="Headerimage1" imagesrc="trans_inter_bank.png" umeenabled="false"  styleclass="Panel_logo"/> 
				</Panel>
                
                	<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
	            	<mba:set var="topCount" value="${topCount+1}"></mba:set>
                </mba:menuAccess>
				</mba:if>
               
	    </Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>
