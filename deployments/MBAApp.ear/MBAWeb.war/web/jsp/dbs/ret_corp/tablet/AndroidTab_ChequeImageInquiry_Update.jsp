<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ChequeImageInquiry_Update" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">



				<!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical" sepspacing="0" vscrollable="true" styleclass="RightMainPaneL_Style">
				
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
				</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="View.AccountNumber"/></Label>

							<Label id="ACCOUNT_ID" name="ACCOUNT_ID" styleclass="ACop_LBL_accDetright">
							
							<mba:out value="${ValueObject1[index].accountNumber}" entity="ACCOUNTID"/>
						</Label>
						


					</Panel>
					
					
					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="View.CheckNumber"/></Label>

						<Input id="CHEQUE_NUMBER" name="CHEQUE_NUMBER" type="number" styleclass="BP_Text_right_Transfer" />
						
				
					</Panel>



					

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
					

			<Panel id="buttons" sepspacing="0" layout="horizontal" styleclass="Transfers_Panel_Components">
				<Button id="BtnView" name="BtnView" type="submit" value="ChequeInq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMain">
					<mba:message key="View.button"/>				
				</Button>
			</Panel>
			
			</Panel>	
			<!--<Input type="text" id="ACCOUNT_ID" name="ACCOUNT_ID" value="<mba:out value="${ValueObject1[index].accountNumber}" />" hidden="1" />
			--><Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ChequeImageInquiry_Update" hidden="1" />
			
			
	
	

	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   	<mba:mbparam/>

</Viewcontainer>
