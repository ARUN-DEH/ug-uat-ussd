<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_CashDeposit_Cmpl" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
 
    <mba:set var="title"><fmt:message key="HomePage.Cash.Deposit"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
    <Panel id="CDCompletionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
	    <Label styleclass="HeaderLabel"  id="CDCompletionLabel1"  sepspacing="0" >
	        <fmt:message key="HomePage.Cash.Deposit"/>
	    </Label>
	    
	    <Panel id="CDCompletionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		    
		    <Panel id="CDCompletionPanel4"  styleclass="TransactionPanelStyle_CD">
			    <Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_3.png" umeenabled="false"/>
            </Panel>
		    
		    <Panel halign="center" id="CTVAuthPanel4"  top="120"  sepspacing="0" styleclass="form_details"  >
		
				<Panel sepspacing="10" top="8%" left="6%">
					
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
	                
				</Panel>
				
				<Panel sepspacing="10" top="9%" left="15%">
					<Label id="CDCompletionLabel2" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>
				
				<Panel layout="horizontal" sepspacing="10" top="15%" left="13%">
					<Label id="CDCompletionLabel3" styleclass="Label_Components_Three">
	                	<fmt:message key="TransactionID"/>
	                </Label>
					<Label id="CDCompletionLabel3" styleclass="Label_Components">
	                	<mbaParams:value key="TRAN_ID"/>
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