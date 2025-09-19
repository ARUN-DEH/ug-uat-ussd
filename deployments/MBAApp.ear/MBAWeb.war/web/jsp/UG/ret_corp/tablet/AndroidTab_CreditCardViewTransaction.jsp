<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_CreditCardViewTransaction" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true">
				
	<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
		<mba:Help/>			
	</Panel>
	
	<Panel id="AcOpdet_PNL_CurrStmDet" styleclass="AcOpMinistmy_PNL_textGen"  layout="horizontal">
		
			<Panel id="AcOpdet_PNL_CurrStmDet1" styleclass="AcOpMinistmy_PNL_textGenLeft"  >
				<Label id="AcOpdet_LBL_CurrStmDet" styleclass="ACop_LBL_accTransLeftBold" >
					<mba:message key="CCViewTrans.CurrStmDetLbl"/>
				</Label>				
			</Panel>					
			
	 </Panel>
					
					<Panel id="AcOpdet_PNL_statementDate" styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_StmDate" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="CCViewTrans.StmDateLbl"/>							
						</Label>
						<Label id="AcOpdet_LBL_statementDate" styleclass="ACop_LBL_accDetright"   >
							<mba:out value="${CC_DETAILS.statementDate}"/>
						</Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_totalAmountDue" styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_AmtDue" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="CCViewTrans.AmtDueLbl"/>
							</Label>
						<Label id="AcOpdet_LBL_totalAmountDue" styleclass="ACop_LBL_accDetright"  >
							<mba:out value="${CC_DETAILS.totalAmountDue}"/>
						</Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_dueDate" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_dueDatelbl" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="CCViewTrans.DueDateLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_dueDate" styleclass="ACop_LBL_accDetright"   >
							<mba:out value="${CC_DETAILS.dueDate}"/>
						</Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_dueDatelbl" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_AvlCreLmtLbl" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="CCViewTrans.AvlCreLmtLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_availableCreditLimit" styleclass="ACop_LBL_accDetright"   >
							<mba:out value="${CC_DETAILS.availableCreditLimit}"/>
						</Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_availableCashLimit" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_AvlCashLmt" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="CCViewTrans.AvlCashLmtLbl"/>
							</Label>
						<Label id="AcOpdet_LBL_availableCashLimit" styleclass="ACop_LBL_accDetright"   >
							<mba:out value="${CC_DETAILS.availableCashLimit}"/>
						</Label>
					</Panel>
				
					<Panel id="AcOpdet_PNL_rewardPoints" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_rewardPointslbl" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="CCViewTrans.RewardPointsLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_rewardPoints" styleclass="ACop_LBL_accDetright"   >
							<mba:out value="${CC_DETAILS.rewardPoints}"/>
						</Label>
					</Panel>				
											
					
					
					<Panel id="AcOpdet_PNL_DateRange" styleclass="TwoColumn_LBL_generic" layout="horizontal" >
						<Label id="AcOpdet_LBL_DateRange" styleclass="AcDem_LBL_HoldISINleft"  >							
							<mba:message key="CCViewTrans.DateRangeLbl"/>							
						</Label>
										
						  <Date id="TXN_FROM_DATE" name="TXN_FROM_DATE" format="<mba:message key="MBTab_DateFormat"/>"  styleclass="AcDem_DATE_DematTxn" >
						  ${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						  </Date>
						 <Label id="AcOpdet_LBL_TO" styleclass="AcDem_LBL_HoldISINTO"  >									
									<mba:message key="CCViewTrans.ToLbl"/>									
						</Label>
						<Date id="TXN_TO_DATE" name="TXN_TO_DATE" format="<mba:message key="MBTab_DateFormat"/>"   styleclass="AcDem_DATE_DematTxnright" >
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>
					</Panel>
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
            <Image id="AcOpdet_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
        </Panel>

			
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
			
						<Button id="reset" name="reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_CreditCardViewTransaction" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="CCViewTrans.Button.Reset"/>
						</Button>
						
						<Button id="continue" name="continue" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="CCViewTrans.Button.Continue"/>
						</Button>
					
					</Panel>						
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>																			
				</Panel>
				
</Viewcontainer>
