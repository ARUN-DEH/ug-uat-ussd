<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_WalletManagement_SubMenu" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >
   <!-- <Panel id="MainPanel" layout="vertical" sepspacing="0" styleclass="MainPanelStyle" > -->
		 
		 <mba:set var="title"><fmt:message key="HomePage.Wallet.Management"/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include> 
	

 
            <Panel  id="LoginPanel" styleclass="Migration_W1">
            
              <mba:set var="check1"><mbaParams:menuIdValue menuid="WT-A2W"/></mba:set>
                  <mba:set var="check2"><mbaParams:menuIdValue menuid="WT-W2A"/></mba:set>
                  <mba:set var="check3"><mbaParams:menuIdValue menuid="WT-W2W"/></mba:set>
                  <mba:set var="check4"><mbaParams:menuIdValue menuid="WI-BAL"/></mba:set>
                  <mba:set var="left" value="0"></mba:set>
                   <mba:set var="top" value="0"></mba:set>
                   <mba:set var="topCount" value="0"></mba:set>
                  
                  <mba:if test='${check1 eq "1"}'>
                   <mba:if test='${topCount eq "3"}'>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="top" value="${topPos+185}"></mba:set>
			                   		<mba:set var="left" value="0"></mba:set>
			                   </mba:if>
	   	<mba:menuAccess menuid="WT-A2W">
			<Panel sepspacing="0"  left="${left}%" top="${top}" styleclass="Migration_W2"  >
				<Button anchor="AB_AccountToWallet" bgcolor="#E6E6E6" id="ML_LOGIN_Button" styleclass="BlockButtonStyle6_4_WM"  type="button" value="account">
		        </Button>
			    <Label id="HeaderLabel112" styleclass="PanelLabelPB">
					<fmt:message key="WM.A2W"/>
			    </Label>
			     <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
					<fmt:message key="WM.A2W.Sub"/>
			     </Label>
			      <Image id="Headerimage1" imagesrc="accounttowallet.png" styleclass="Panel_logo_PB" umeenabled="false" />
		</Panel>
		 <mba:set var="left" value="${left+307}"></mba:set>
		  <mba:set var="topCount" value="${topCount+1}"></mba:set>
		</mba:menuAccess>
		</mba:if>
		
		
		 <mba:if test='${check2 eq "1"}'>
                   <mba:if test='${topCount eq "3"}'>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="top" value="${topPos+185}"></mba:set>
			                   		<mba:set var="left" value="0"></mba:set>
			                   </mba:if>
		<mba:menuAccess menuid="WT-W2A">
		<Panel sepspacing="0" left="${left}" top="${top}" styleclass="Migration_W2">
						<Button anchor="AB_WalletToAccount" bgcolor="#E6E6E6" id="ML_LOGIN_Button" styleclass="BlockButtonStyle6_4_WM" type="button" value="account">
		           		 </Button>
			            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
							<fmt:message key="WM.W2A"/>
			            </Label>
			              <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
							<fmt:message key="WM.W2A.Sub"/>
			            </Label>
			             <Image id="Headerimage1" imagesrc="wallettoaccount.png" styleclass="Panel_logo_PB" umeenabled="false" />
		</Panel>   
		   <mba:set var="left" value="${left+307}"></mba:set>
		  <mba:set var="topCount" value="${topCount+1}"></mba:set>
		</mba:menuAccess>
		</mba:if>
		
		
		 <mba:if test='${check3 eq "1"}'>
                   <mba:if test='${topCount eq "3"}'>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="top" value="${topPos+185}"></mba:set>
			                   		<mba:set var="left" value="0"></mba:set>
			                   </mba:if>
		  <mba:menuAccess menuid="WT-W2W"> 	
		<Panel sepspacing="0" left="${left}" top="${top}" styleclass="Migration_W2" >
						<Button anchor="AB_WalletToWallet" bgcolor="#E6E6E6" id="ML_LOGIN_Button" styleclass="BlockButtonStyle6_4_WM" type="button" value="account">
		           		 </Button>
			            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
								<fmt:message key="WM.W2W"/>
			            </Label>
			              <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
								<fmt:message key="WM.W2W.Sub"/>
			            </Label>
			             <Image id="Headerimage1" imagesrc="walletttowallet.png" styleclass="Panel_logo_PB" umeenabled="false" />
		</Panel>
		 <mba:set var="left" value="${left+307}"></mba:set>
		  <mba:set var="topCount" value="${topCount+1}"></mba:set>
		</mba:menuAccess>
		</mba:if>
		
	
	    <mba:if test='${check4 eq "1"}'>
                   <mba:if test='${topCount eq "3"}'>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="top" value="${topPos+185}"></mba:set>
			                   		<mba:set var="left" value="0"></mba:set>
			                   </mba:if>
		<mba:menuAccess menuid="WI-BAL">
		<Panel sepspacing="0" left="${left}" top="${top}"  styleclass="Migration_W2">
						<Button anchor="AB_WalletBalance" bgcolor="#E6E6E6" id="ML_LOGIN_Button" styleclass="BlockButtonStyle6_4_WM" type="button" value="account">
		           		 </Button>
			            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
								<fmt:message key="WM.WalBal"/>

			            </Label>
			              <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
								<fmt:message key="WM.WalBal.Sub"/>
			            </Label>
			             <Image id="Headerimage1" imagesrc="walletbalance.png" styleclass="Panel_logo_PB" umeenabled="false" />
		</Panel>
		 <mba:set var="left" value="${left+307}"></mba:set>
		  <mba:set var="topCount" value="${topCount+1}"></mba:set>
		</mba:menuAccess>
		</mba:if>
			

	
	
 		 </Panel> 
 		
 	
<mbaParams:mbparam/>
<mbaParams:sessionKey/>	
</Viewcontainer>

