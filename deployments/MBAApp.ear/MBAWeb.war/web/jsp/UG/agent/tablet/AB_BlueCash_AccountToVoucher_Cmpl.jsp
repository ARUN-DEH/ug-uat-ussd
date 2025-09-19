<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_BlueCash_AccountToVoucher_Cmpl" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Vouchers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="ATVCmplPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="ATVCmplLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="BlueCash.AccountToVoucher"/>
		</Label>
		
		<Panel id="ATVCmplPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="ATVCmplPanel3" styleclass="TransactionPanelStyle_5">
				<Image styleclass="Migration_CR2" id="Headerimage1" imagesrc="step4_4.png" umeenabled="false"/>
        	</Panel>
			
			<Panel halign="center" id="ATVCmplPanel4"  sepspacing="0" styleclass="Migration_CR5">
		
				<Panel sepspacing="10" styleclass="Migration_CR6">
					
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
	                
				</Panel>
				
				<Panel sepspacing="10" styleclass="Migration_CR7">
					<Label id="SFTCompletionLabel2" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>
				
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CR8">
					<Label id="SFTCompletionLabel3" styleclass="Label_Components_Three">
	                	<fmt:message key="TransactionID"/>
	                </Label>
					<Label id="SFTCompletionLabel3" styleclass="Label_Components">
	                	<mbaParams:value key="TRAN_ID"/>
	                </Label>
				</Panel>
				
            </Panel>
            
         	<Panel sepspacing="15" styleclass="Migration_CR9">
            	<Button value="Ok" id="OkButton" styleclass="Button_Ok" type="submit">
            		<fmt:message key="Button.OK"/>
                </Button>
            </Panel>
            
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>