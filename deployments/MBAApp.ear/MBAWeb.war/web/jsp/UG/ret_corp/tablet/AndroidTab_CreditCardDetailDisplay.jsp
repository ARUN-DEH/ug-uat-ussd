<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_CreditCardDetailDisplay" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">


		 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" vscrollable="true" >
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>
					
					
					<Panel id="AcOpdet_PNL_CardNbr" styleclass="TwoColumn_LBL_generic"  >
											<Label  styleclass="ACop_LBL_accDetleft" >
												<mba:message key="CCDetDisp.CardNbrLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >												
												<mba:out value="${CC_DETAILS.cardNo}" entity="CREDITCARDNO"/>
											</Label>
										</Panel>
										
										<Panel id="AcOpdet_PNL_Purchases" styleclass="TwoColumn_LBL_generic"  >
											<Label  styleclass="ACop_LBL_accDetleft" >
												<mba:message key="CCDetDisp.PurchasesLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >												
												<mba:out value="${CC_DETAILS.purchases}"/>
											</Label>
										</Panel>
										
										<Panel id="AcOpdet_PNL_PrevBal"  styleclass="TwoColumn_LBL_generic" >
											<Label  styleclass="ACop_LBL_accDetleft" >
												<mba:message key="CCDetDisp.PrevBalLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >
												<mba:out value="${CC_DETAILS.previousBalances}"/>												
											</Label>
										</Panel>
										
										<Panel id="AcOpdet_PNL_CashAdvance" styleclass="TwoColumn_LBL_generic" >
											<Label  styleclass="ACop_LBL_accDetleft"   >
												<mba:message key="CCDetDisp.CashAdvLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >
												<mba:out value="${CC_DETAILS.cashAdvance}"/>												
											</Label>
										</Panel>
										
										<Panel id="AcOpdet_PNL_PayCredit" styleclass="TwoColumn_LBL_generic" >
											<Label  styleclass="ACop_LBL_accDetleft" >
												<mba:message key="CCDetDisp.PayCreditLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >
												<mba:out value="${CC_DETAILS.paymentCredit}"/>	
											</Label>
										</Panel>
									
										<Panel id="AcOpdet_PNL_latePaymentCharges" styleclass="TwoColumn_LBL_generic" >
											<Label styleclass="ACop_LBL_accDetleft" >
												<mba:message key="CCDetDisp.LatePayLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >												
												<mba:out value="${CC_DETAILS.latePaymentCharges}"/>
											</Label>
										</Panel>
										
										<Panel id="AcOpdet_PNL_serviceCharges"  styleclass="TwoColumn_LBL_generic" >
											<Label  styleclass="ACop_LBL_accDetleft" >
												<mba:message key="CCDetDisp.ServChargLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >
												<mba:out value="${CC_DETAILS.serviceCharges}"/>
											</Label>
										</Panel>
												
											
										<Panel id="AcOpdet_PNL_statementDate" styleclass="TwoColumn_LBL_generic" >
											<Label  styleclass="ACop_LBL_accDetleft" >
												<mba:message key="CCDetDisp.BillingDateLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >												
												<mba:out value="${CC_DETAILS.statementDate}"/>
											</Label>
										</Panel>
										
										<Panel id="AcOpdet_PNL_dueDate" styleclass="TwoColumn_LBL_generic" >
											<Label  styleclass="ACop_LBL_accDetleft" >
												<mba:message key="CCDetDisp.PayDueDateLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >												
												<mba:out value="${CC_DETAILS.dueDate}"/>
											</Label>
										</Panel>
										
										<Panel id="AcOpdet_PNL_rewardPoints" styleclass="TwoColumn_LBL_generic" >
											<Label  styleclass="ACop_LBL_accDetleft" >
												<mba:message key="CCDetDisp.RewClosingPtBalLbl"/>
											</Label>
											<Label  styleclass="ACop_LBL_accDetright" >												
												<mba:out value="${CC_DETAILS.rewardPoints}"/>
											</Label>
										</Panel>	
						<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
						<mba:mbparam/>
					
						</Panel>

</Viewcontainer>