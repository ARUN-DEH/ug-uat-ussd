<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_PayBillerAcc2Acc_Cmpl" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
 <!-- <Panel id="MainPanel" layout="vertical"  sepspacing="0"   styleclass="MainPanelStyle"> -->

		<mba:set var="title"><fmt:message key="HomePage.Pay.Biller"/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
		</jsp:include> 
	    
	    <Panel id="PBCompletionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">			
			
			<Label styleclass="HeaderLabel" id="PBCompletionLabel1" sepspacing="0" >
				<fmt:message key="PayBiller.Acc2Acc"/>
			</Label>	
		
		<Panel id="PBCompletionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">		
			
			<Panel id="LPanel"  styleclass="TransactionPanelStyle_PB">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_4.png" umeenabled="false"/>
        	</Panel>			
			
			<Panel halign="center" id="PBCompletionPanel4"  sepspacing="0" styleclass="Migration_CR5"  >
		
				<Panel sepspacing="10" styleclass="Migration_CR6">
					
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
	                
				</Panel>
				
				<Panel sepspacing="10" styleclass="Migration_CR7">
					<Label id="PBCompletionLabel2" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>
				
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CR8">
					<Label id="PBCompletionLabel3" styleclass="Label_Components_Three">
	                	<fmt:message key="TransactionID"/>
	                </Label>
					<Label id="PBCompletionLabel3" styleclass="Label_Components">
	                	<mbaParams:value key="TRAN_ID"/>
	                </Label>
				</Panel>
				
            </Panel>
            
		    <Panel sepspacing="15"   id="Button_Panel" styleclass="Migration_CR9">
		        <Button value="Ok"  id="OKButton" styleclass="Button_Ok"  type="submit">
			        <fmt:message key="Button.OK"/>
			    </Button>
		    </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>