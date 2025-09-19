<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_Success_RDC_Transfer" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

       
           



						 
						 
						  
            			 	
            			
									
				           	 
					

			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">			
		<Panel layout="vertical"  border="1" height="70%" width="70%"  halign="center"  >
                   <Label halign="center" fontcolor="#000000" top="17%" fontstyle="bold">				
							<mba:message key="RDC.chqStatus" />
						</Label>
						
					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft" left="20%"><mba:message key="RDC.TransactionID" /></Label>

						<Label styleclass="RDC_labelRight" >				
						${TRANSACTION_ID}
						</Label>
						


					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components"  >

						<Label styleclass="ACop_LBL_accDetleft"  left="20%">
							<mba:message key="RDC.Deposit" />
						</Label>
						<Label styleclass="RDC_labelRight" >				
							<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" /> - ${ValueObject1[CREDIT_ACCOUNT].accountNickName}
						</Label>

					</Panel>

					<Panel id="amount" styleclass="Transfers_Panel_Components" >
						<Label styleclass="ACop_LBL_accDetleft" left="20%">
							<mba:message key="RDC.Amount" />
						</Label>

						<Label styleclass="RDC_labelRight">				
						${TXN_CRN} ${ENTRY_AMT}
						</Label>

					</Panel>

				

				<Button id="BtnAnotherDeposit" name="BtnAnotherDeposit"  type="Button" value="Login" height="40dp" fontcolor="#ffffff" margintop="40dp" width="353dp" halign="center" anchor="AndroidTab_Initiate_RDC_Transfer&amp;CLICKED=TXN&amp;menuId=MRDC&amp;CREDIT_ACCOUNT=0" bgimagesrc="primary_action_blue.png">
						<mba:message key="RDC.MakeAnotherDepositBtn" />	
						</Button>


					

			<!-- 	 <Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="ResetMMID" name="ResetMMID" type="submit"  value="Login" anchor="AndroidTab_PaymentMMID&amp;menuId=IMPSFT" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							Front
						</Button>
						<Button id="ContiueRqMMIDFT" name="ContiueRqMMIDFT"  type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
							Back
						</Button>
					</Panel> 
				 -->
				 
				 <Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_Success_RDC_Transfer" hidden="1" />
				</Panel>
			
</Panel>
		
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</Viewcontainer>