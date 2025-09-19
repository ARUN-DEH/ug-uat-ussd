<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ViewRDChequeDetails" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

      
             
            			
           	 	
				           	 
										
								
										
				            			
				            	
										
										
				            		
                           	
				           	 
										
				            			
				       
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" >

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
							<mba:Help/>
					</Panel>
					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="RDC.ReferenceNo"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							${SELECTED_CHEQUE.transactionId}
						</Label>
						


					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="RDC.Amount"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							${SELECTED_CHEQUE.userEnteredAmount}
						</Label>

					</Panel>

					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
								<mba:message key="RDC.Depositedon"/>
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						${SELECTED_CHEQUE.submitDate} ${SELECTED_CHEQUE.submitTime}
						</Label>

					</Panel>
					
					
					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="RDC.Deposit"/>	
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
					${SELECTED_CHEQUE.userAccountNumber}
						</Label>

					</Panel>



	
					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="RDC.Status"/>	
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						${SELECTED_CHEQUE.transactionStatus}
						</Label>

					</Panel>
					
					
					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="RDC.ViewCheckImages"/>
						</Label>
		
					</Panel>
					
					
					
					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="RDC.FrontFace"/>		
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:message key="RDC.BackFace"/>
						</Label>

					</Panel>
					
					
					
					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Image id="Front_Image" name="Front_Image" imagesrc="${IMG_URL};jsessionid=${dispatchsessionkey}?CMS_DOC_NAME=${CHQ_FRONT_IMG}" umeenabled="false" styleclass="RDC_FrontImage2">
					
						</Image>
						<Image id="Back_Image" name="Back_Image" imagesrc="${IMG_URL};jsessionid=${dispatchsessionkey}?CMS_DOC_NAME=${CHQ_BACK_IMG}" umeenabled="false" styleclass="RDC_BackImage2">				
						
						</Image>

					</Panel>
					


				

					


				<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	
				
				</Panel>
			

	

</Viewcontainer>