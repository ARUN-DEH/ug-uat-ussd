<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_InterBankTransfer_Cmpl" supportedorientation="all" bgimagesrc="background_db.png" stylesheet="AB_android_tablet_styles">

	<mba:set var="title"><fmt:message key="HomePage.Transfers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="IBTCompletionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="IBTCompletionLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Transfer.InterBankTransfer"/>
		</Label>
			
		<Panel id="IBTCompletionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="IBTCompletionPanel3" styleclass="TransactionPanelStyle_Transfer12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_4.png" umeenabled="false" />
        	</Panel>
			
			<Panel halign="center" id="IBTCompletionPanel4" sepspacing="0" styleclass="Migration_CR5"  >
		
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