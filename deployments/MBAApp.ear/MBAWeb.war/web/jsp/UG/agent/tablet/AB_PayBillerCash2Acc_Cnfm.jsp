<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_PayBillerCash2Acc_Cnfm" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
		
		<mba:set var="title"><fmt:message key="HomePage.Pay.Biller"/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
		</jsp:include> 
	    
	    <Panel id="PBPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
			
			<Label styleclass="HeaderLabel" id="PBLabel1" sepspacing="0" >
				<fmt:message key="PayBiller.Cash2Acc"/>
			</Label>
		
		<Panel id="PBPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="LPanel" styleclass="TransactionPanelStyle_PB">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
        	</Panel>
        	
        	<%@ include file="AB_Error.jsp"%>        	
         	
         	<Panel halign="center" id="PBPanel3" layout="vertical"  sepspacing="0" styleclass="Migration_Acc8"  >
 			
 			<Panel  styleclass="Migration_LO6" layout="horizontal"   sepspacing="10">
				<Label  id="PBLabel2"  styleclass="Label_Components_Bluecash">
					<fmt:message key="PayBiller.Selected.Biller"/>
                </Label>
                <mba:set var="BID"><mbaParams:value key="BID"/></mba:set>
				<mba:forEach items="${ValueObject6}" var="ids">
				<mba:if test="${ids.billerId eq BID}">
             	<Label  id="PBLabel3"  styleclass="Label_Components_billername">
					<mba:out value="${ids.billerName}"/>
                </Label>
                </mba:if>
                </mba:forEach>
			</Panel>
			
			<Panel styleclass="Migration_LO6" layout="horizontal" sepspacing="10">
				<Label  id="PBLabel4" styleclass="Label_Components_Bluecash">
					<fmt:message key="PayBiller.BillerReference"/>
                </Label>
                <Label  id="PBLabel5" styleclass="Label_Components_billername">
					<mbaParams:value key="CONID"/>
                </Label>
			</Panel>
			
			<Panel styleclass="Migration_LO6" layout="horizontal"  sepspacing="10">
				<Label id="PBLabel6" styleclass="Label_Components_Bluecash">
					<fmt:message key="PayBiller.MobileNo"/>
                </Label>
                <Label id="CTVTxnLabel6" styleclass="Label_Components_one">
					<mba:out value="${COUNTRY_CODE}"/>
				</Label>
                <Label  id="PBLabel7" styleclass="Label_Components_Two">
					 <mbaParams:value key="DepositorMobileNo"/> 
                </Label>
			</Panel>
			
			
			
			<Panel styleclass="Migration_LO6" layout="horizontal"  sepspacing="10">
				<Label  id="PBLabel8" styleclass="Label_Components_Bluecash">
					<fmt:message key="PayBiller.BillAmount"/>
                </Label>
               	<Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
					<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			   	</Label>
               	<Label id="PBLabel9" styleclass="Label_Components_Two">
					<mbaParams:value key="Amount"/>
               	</Label>
			</Panel>
		</Panel>
			
			<Panel halign="center" sepspacing="15" styleclass="Migration_CR12"  layout="horizontal"  >
				<%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
			 
			 <Panel layout="horizontal" id="Button_Panel" styleclass="Migration_CR13"  sepspacing="12"  >
				<Button value="Back"   styleclass="Button_All"  id="BackButton"  type="submit">
      				<fmt:message key="Button.Back"/>
      			</Button>
				<Button value="Continue"  id="ContinueButton" styleclass="Button_All"   type="submit">
      				<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel"  id="CancelButton" styleclass="Button_Cancel"  type="submit">
      				<fmt:message key="Button.Cancel"/>
      			</Button>         
			</Panel>
			
         </Panel>
     </Panel>
 	 <mbaParams:mbparam/>
     <mbaParams:sessionKey/>		
</Viewcontainer>
