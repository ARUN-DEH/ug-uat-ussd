<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_AirtimeAcc2MobVoucherTopUp_Cmpl" supportedorientation="all" bgimagesrc="background_db.png" stylesheet="AB_android_tablet_styles">

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="ATMVoucherCmplPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="ATMVoucherCmplLabel1" styleclass="HeaderLabel">
			 <fmt:message key="Airtime.Acc2MobVoucher"/>
		</Label>
		
		<Panel id="ATMVoucherCmplPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="ATMVoucherCmplPanel3" styleclass="TransactionPanelStyle_Airtime12">
				<Image left="9%" top="3%" id="Headerimage1" imagesrc="step4_4.png" umeenabled="false"/>
        	</Panel>
			
			<Panel halign="center" id="ATMVoucherCmplPanel4" top="120" sepspacing="0" styleclass="form_details">
		
				<Panel sepspacing="10" top="8%" left="6%">
					
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
	                
				</Panel>
				
				<Panel sepspacing="10" top="9%" left="15%">
					<Label id="SFTCompletionLabel2" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>
				
				<Panel layout="horizontal" sepspacing="10" top="15%" left="13%">
					<Label id="SFTCompletionLabel3" styleclass="Label_Components_Three">
	                	<fmt:message key="TransactionID"/>
	                </Label>
					<Label id="SFTCompletionLabel3" styleclass="Label_Components">
	                	<mbaParams:value key="TRAN_ID"/>
	                </Label>
				</Panel>
				
            </Panel>
            
            <Panel sepspacing="15" left="45%" id="Button_Panel" top="85%">
		   		<Button value="Ok" id="OKButton" styleclass="Button_Ok" type="submit">
			        <fmt:message key="Button.OK"/>
			    </Button>
		   	</Panel>
			
		</Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</Viewcontainer>