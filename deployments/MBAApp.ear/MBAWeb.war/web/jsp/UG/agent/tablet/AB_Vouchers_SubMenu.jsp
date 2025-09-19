<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_BlueCash_submenu" supportedorientation= "all"  stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >
   
    <mba:set var="title"><fmt:message key="HomePage.Vouchers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
    	<jsp:param name="isSubMenu" value="Y" />
	</jsp:include>   
	
    <Panel id="LoginPanel" styleclass="Migration_Voucher">
	
	    	
	    <mba:set var="checkMenu"><mbaParams:menuIdValue menuid="VI-C3"/></mba:set>
        <mba:set var="checkMenu1"><mbaParams:menuIdValue menuid="VI-A3"/></mba:set>
        <mba:set var="checkMenu2"><mbaParams:menuIdValue menuid="VR-VC"/></mba:set>
        <mba:set var="checkMenu3"><mbaParams:menuIdValue menuid="VR-VA"/></mba:set>
            	
        <mba:set var="left" value="0"></mba:set>
        <mba:set var="top" value="0"></mba:set>
        <mba:set var="topCount" value="0"></mba:set>
			
		<mba:if test='${checkMenu eq "1"}'>
            <mba:if test='${topCount eq "3"}'>
				<mba:set var="topCount" value="0"></mba:set>
			    <mba:set var="top" value="${topPos+185}"></mba:set>
			    <mba:set var="left" value="0"></mba:set>
			</mba:if>
			
	    <mba:menuAccess menuid="VI-C3">
			<Panel  sepspacing="0"  left="${left}" top="${top}" width="320" height="180"> 
				<Button anchor="AB_BlueCash_CashToVoucher"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle5_submenu" type="button" value="account">
          		 </Button>
            	<Label id="HeaderLabel112" styleclass="PanelLabelPB">
					<fmt:message key="Voucher.CashToVoucher"/>
            	</Label>
              	<Label id="HeaderLabel112" styleclass="PanelLabel_PB">
					<fmt:message key="Voucher.CashToVoucher.Sub"/>
           	 	</Label>                
           		<Image id="Headerimage1" imagesrc="vouchers_icon1.png" umeenabled="false"  styleclass="Panel_logo_PB"/>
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
			                   
			<mba:menuAccess menuid="VI-A3">
				
			<Panel  sepspacing="0"  left="${left}" top="${top}" width="320" height="180">
				<Button anchor="AB_BlueCash_Account2Voucher"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle5_submenu" type="button" value="account">
	          	</Button>
	            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
					<fmt:message key="Voucher.AccountToVoucher"/>
	            </Label>
	            <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
					<fmt:message key="Voucher.AccountToVoucher.Sub"/>
	            </Label>	        
	           	<Image id="Headerimage1" imagesrc="vouchers_icon2.png" umeenabled="false"  styleclass="Panel_logo_PB"/>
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
			
			<mba:menuAccess menuid="VR-VC">			
			<Panel  sepspacing="0"  left="${left}" top="${top}" width="320" height="180">
				<Button anchor="AB_BlueCash_VoucherToCash"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle5_submenu" type="button" value="account">
	          	</Button>
	            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
					<fmt:message key="Voucher.VoucherToCash"/>
	            </Label>
	              <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
					<fmt:message key="Voucher.VoucherToCash.Sub"/>
	            </Label>
	           <Image id="Headerimage1" imagesrc="vouchers_icon3.png" umeenabled="false"  styleclass="Panel_logo_PB"/> 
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
			
			<mba:menuAccess menuid="VR-VA">			
			<Panel  sepspacing="0" left="${left}" top="${top}" width="320" height="180">
				<Button anchor="AB_BlueCash_VoucherToAccount"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle5_submenu" type="button" value="account">
	          	</Button>
	            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
					<fmt:message key="Voucher.VoucherToAccount"/>
	            </Label>
	            <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
					<fmt:message key="Voucher.VoucherToAccount.Sub"/>
	            </Label>
	           <Image id="Headerimage1" imagesrc="vouchers_icon4.png" umeenabled="false"  styleclass="Panel_logo_PB"/> 
			</Panel>
			
			<mba:set var="left" value="${left+325}"></mba:set>
		 	<mba:set var="topCount" value="${topCount+1}"></mba:set>
		
		</mba:menuAccess>
		</mba:if>

	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</Viewcontainer>

