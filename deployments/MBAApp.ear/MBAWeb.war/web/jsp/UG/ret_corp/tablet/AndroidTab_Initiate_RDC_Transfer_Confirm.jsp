<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_Initiate_RDC_Transfer_Confirm" layout="vertical" bgimagesrc="fb_login_bg.png"  pagetype="update">
    

    

                  
        
            



	
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
				</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="RDC.Deposit"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" /> - ${ValueObject1[CREDIT_ACCOUNT].accountNickName}
						</Label>
						


					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="RDC.Amount"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							${TXN_CRN} ${ENTRY_AMT}
						</Label>

					</Panel>

					
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>


<mba:authorization/>

					 	<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="reset" name="reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login"
							
							styleclass="Button_rightGrey_TransferMain">
						<mba:message key="RDC.BtnModify"/>		
							
							
							<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
						</Button>
						<Button id="BtnSubmit" name="BtnSubmit" type="submit" value="Login" bgimagesrc="primary_action_blue.png"
							
							 styleclass="Button_rightGrey_TransferMainRight">
						<mba:message key="RDC.BtnSubmit"/>			
						</Button>
					</Panel>
				<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_Initiate_RDC_Transfer_Confirm" hidden="1" />
				</Panel>
		

		
	
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
</Viewcontainer>

