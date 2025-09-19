<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_AirtimeTopUpSubMenu" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp">
    	<jsp:param name="title" value="${title}"/>
    	<jsp:param name="isSubMenu" value="Y" />
	</jsp:include>   
		
	<Panel  id="LoginPanel" styleclass="Migration_AT10" >
	  
	<mba:set var="checkMenu"><mbaParams:menuIdValue menuid="PA-AMOB"/></mba:set>
    <mba:set var="checkMenu1"><mbaParams:menuIdValue menuid="PA-CMOB"/></mba:set>
    <mba:set var="checkMenu2"><mbaParams:menuIdValue menuid="PA-AMOBVOU"/></mba:set>
    <mba:set var="checkMenu3"><mbaParams:menuIdValue menuid="PA-CMOBVOU"/></mba:set>
            	
    	<mba:set var="leftPos" value="0"></mba:set>
		<mba:set var="topPos" value="0"></mba:set>
		<mba:set var="topCount" value="0"></mba:set>
			
		<mba:if test='${checkMenu eq "1"}'>
            <mba:if test='${topCount eq "3"}'>
				<mba:set var="topCount" value="0"></mba:set>
			    <mba:set var="top" value="${topPos+185}"></mba:set>
			    <mba:set var="left" value="0"></mba:set>
			</mba:if>
			
	    	<mba:menuAccess menuid="PA-AMOB">
			<Panel sepspacing="0" left="${left}" top="${top}" styleclass="Migration_AT11">
				<Button anchor="AB_AirtimeAcc2MobDirectTopUp"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle9_submenu" type="button" value="account">
	          	</Button>
	            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
					<fmt:message key="Airtime.Acc2MobDirect"/>
	            </Label>
	            <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
					<fmt:message key="Airtime.Acc2MobDirect.sub"/>
	            </Label>	        
	           	<Image id="Headerimage1" imagesrc="mob_recharge_icon1.png" umeenabled="false"  styleclass="Panel_logo_PB"/>
			</Panel> 
			
			<mba:set var="left" value="${left+325}"></mba:set>
		 	<mba:set var="topCount" value="${topCount+1}"></mba:set>
		</mba:menuAccess>
		</mba:if>
				
		<mba:if test='${checkMenu1 eq "1"}'>
        <mba:if test='${topCount eq "3"}'>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="top" value="${topPos+185}"></mba:set>
			                   		<mba:set var="left" value="0"></mba:set>
			                   </mba:if>
			
			<mba:menuAccess menuid="PA-CMOB">
			<Panel sepspacing="0" left="${left}" top="${top}" styleclass="Migration_AT11">
				<Button anchor="AB_AirtimeCash2MobDirectTopUp"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle9_submenu" type="button" value="account">
	          		 </Button>
	            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
						  <fmt:message key="Airtime.Cash2MobDirect"/>
	            </Label>
	              <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
						  <fmt:message key="Airtime.Cash2MobDirect.sub"/>
	            </Label>
	           <Image id="Headerimage1" imagesrc="mob_recharge_icon2.png" umeenabled="false"  styleclass="Panel_logo_PB"/> 
			</Panel>
			
			<mba:set var="left" value="${left+325}"></mba:set>
		 	<mba:set var="topCount" value="${topCount+1}"></mba:set>
		</mba:menuAccess>
		</mba:if>
				
		<mba:if test='${checkMenu2 eq "1"}'>
                   <mba:if test='${topCount eq "3"}'>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="top" value="${topPos+185}"></mba:set>
			                   		<mba:set var="left" value="0"></mba:set>
			                   </mba:if>
	  		
			<mba:menuAccess menuid="PA-AMOBVOU">                   
			<Panel sepspacing="0" left="${left}" top="${top}" styleclass="Migration_AT11">
				<Button anchor="AB_AirtimeAcc2MobVoucherTopUp" id="ML_LOGIN_Button" styleclass="BlockButtonStyle9_submenu" bgcolor="#E6E6E6" type="button" value="account">
	          		 </Button>
	            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
						  <fmt:message key="Airtime.Acc2MobVoucher"/> 
	            </Label>
	              <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
						  <fmt:message key="Airtime.Acc2MobVoucher.sub"/>
	            </Label>	        
	           <Image id="Headerimage1" imagesrc="mob_recharge_icon3.png" umeenabled="false"  styleclass="Panel_logo_PB"/>
			</Panel>  
		
			<mba:set var="left" value="${left+325}"></mba:set>
		 	<mba:set var="topCount" value="${topCount+1}"></mba:set>
		</mba:menuAccess>
		</mba:if>
				
				
		<mba:if test='${checkMenu3 eq "1"}'>
                   <mba:if test='${topCount eq "3"}'>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="top" value="${topPos+185}"></mba:set>
			                   		<mba:set var="left" value="0"></mba:set>
			                   </mba:if>
	  		
			<mba:menuAccess menuid="PA-CMOBVOU">
			<Panel sepspacing="0" left="${left}" top="${top}" styleclass="Migration_AT11">
				<Button anchor="AB_AirtimeCash2MobVoucherTopUp"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle9_submenu" type="button" value="account">
	          		 </Button>
	            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
						  <fmt:message key="Airtime.Cash2MobVoucher"/>
	            </Label>
	              <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
						  <fmt:message key="Airtime.Cash2MobVoucher.sub"/>
	            </Label>
	           <Image id="Headerimage1" imagesrc="mob_recharge_icon3.png" umeenabled="false"  styleclass="Panel_logo_PB"/> 
			</Panel>
			
			<mba:set var="left" value="${left+325}"></mba:set>
		 	<mba:set var="topCount" value="${topCount+1}"></mba:set>
		</mba:menuAccess>
		</mba:if>
		
 	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</Viewcontainer>

