<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ChequesEnqSelAcc" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
			

				<!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" >
				
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
				</Panel>

				<Panel id="from" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_AccountNbr"  styleclass="ACop_LBL_accDetleft">
							<mba:message key="Cheques.ChqEnq.AccountNbr"/>
						</Label>
		
						<Label id="ACop_LBL_AccountID" styleclass="ACop_LBL_accDetright">
							<mba:out value="${ValueObject1[ACCT].accountNumber}" entity="ACCOUNTID"/>
						</Label>
					</Panel>
					
					<Panel id="date" styleclass="Transfers_Panel_Components" sepspacing="0"  >
						<Label id="ACop_LBL_DateRange" styleclass="ACop_LBL_accDetleft">							
							<mba:message key="Cheques.ChqEnq.DateRange"/>
						</Label>
                	<Panel id="DateSmall"  layout="horizontal" sepspacing="24dp"   styleclass="Transfers_Panel_Components_Radio_View"> 
						<Date id="FROM_DATE" name="FROM_DATE" format="<mba:message key="MBTab_DateFormat"/>" placeholder="From" styleclass="Transfer_date_right_transfer">
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>
						<Date id="TO_DATE" name="TO_DATE" format="<mba:message key="MBTab_DateFormat"/>" placeholder="To"  styleclass="Transfer_date_right_View">
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>
					</Panel>
					</Panel>	

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
					

			<Panel id="buttons" sepspacing="0" layout="horizontal" styleclass="Transfers_Panel_Components">
				<Button id="ChequeInq" type="submit" name="ChequeInq" value="ChequeInq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMain">
					<mba:message key="Cheques.ChqEnq.BtnInquire"/>					
				</Button>
			</Panel>
			
			<Input type="text" id="OPERATIVEACCOUNTID" name="OPERATIVEACCOUNTID" value="<mba:out value="${ValueObject1[ACCT].accountNumber}" />" hidden="1" />
			<Input type="text" id="USERCHOSENACCID" name="USERCHOSENACCID" value="<mba:out value="${ValueObject1[ACCT].accountNumber}" object="USERCHOSENACCID"/>" hidden="1" />
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
   	<mba:mbparam/>
</Panel>

</Viewcontainer>
