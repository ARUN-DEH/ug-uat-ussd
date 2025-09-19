<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_WalletToWallet_Cmpl"  stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
<mba:set var="title"><fmt:message key="HomePage.Wallet.Management"/></mba:set>
<jsp:include page="AB_Header.jsp" >
<jsp:param name="title" value="${title}"/>
</jsp:include>
		
	<Panel id="WMCompletionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		
		<Label styleclass="HeaderLabel" id="HeaderLabel112" sepspacing="0" >
			<fmt:message key="WM.W2W"/>
		</Label>
        
        <Panel id="WMCompletionPanel2" sepspacing="0" styleclass="TransactionPanelStyle">
		    
		    <Panel id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_3.png" umeenabled="false"/>
			</Panel>
			
			<Panel halign="center" id="WMCompletionPanel4"  top="120"  sepspacing="0" styleclass="form_details"  >
		
				<Panel sepspacing="10" top="8%" left="6%">
					
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
	                
				</Panel>
				
				<Panel sepspacing="10" top="9%" left="15%">
					<Label id="WMCompletionLabel2" styleclass="Label_Components_Three">
		   				<mbaParams:value key="SUCCESS_MESSAGE"/>
					</Label>
				</Panel>
				
				<Panel layout="horizontal" sepspacing="10" top="15%" left="13%">
					<Label id="WMCompletionLabel3" styleclass="Label_Components_Three">
	                	<fmt:message key="TransactionID"/>
	                </Label>
					<Label id="WMCompletionLabel3" styleclass="Label_Components">
	                	<mba:out value="${ValueObject1.transactionId}"/>
	                </Label>
				</Panel>
				
            </Panel>
            
            <Panel sepspacing="15"  left="45%" id="Button_Panel" top="85%">
		        <Button value="Ok"  id="OKButton" styleclass="Button_Ok"  type="submit">
			        <fmt:message key="Button.OK"/>
			    </Button>
		    </Panel>
	
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>