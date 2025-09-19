<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_LoanActDetailDisplay" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">


			 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>

					
						<!-- commented for new Testing -->						
					

					<Panel id="AcOpdet_PNL_ACCOUNTID" styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_AccNbr" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.ActNbrLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_ACCOUNTID" styleclass="ACop_LBL_accDetright"   >
							<mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/></Label>						
					</Panel>
					
					<Panel id="AcOpdet_PNL_ACCOUNT_NICKNAME" styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_ACC_NICKNAME" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.NckNameLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_ACCOUNT_NICKNAME" styleclass="ACop_LBL_accDetright"  ><mba:out name="ACCOUNT_NICKNAME" object="cache" /></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_ACCOUNT_STATUS" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_ACC_STATUS" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.StatusLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_ACCOUNT_STATUS" styleclass="ACop_LBL_accDetright"   ><mba:out name="ACCOUNT_STATUS" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_ACCOUNT_TYPE_DESCRIPTION" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_ACC_TYPE_DESCRIPTION" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.TypeLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_ACCOUNT_TYPE_DESCRIPTION" styleclass="ACop_LBL_accDetright"   ><mba:out name="ACCOUNT_TYPE_DESCRIPTION" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_AMOUNT_TYPE" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_AMT_TYPE" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.AmtTypeLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_AMOUNT_TYPE" styleclass="ACop_LBL_accDetright"   ><mba:out name="AMOUNT_TYPE" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_AVAILABLE_BAL" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_AVAILABLE_BALANCE" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.AvlBalLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_AVAILABLE_BAL" styleclass="ACop_LBL_accDetright"   ><mba:out name="AVAILABLE_BAL" object="cache"/></Label>
					</Panel>
				
					<Panel id="AcOpdet_PNL_SANCTION_DATE" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_LOAN_SANCTION_DATE" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.LoanSancDateLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_SANCTION_DATE" styleclass="ACop_LBL_accDetright"   ><mba:out name="SANCTION_DATE" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_SANCTION_AMOUNT" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_SANCTION_AMT" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.SanctionedAmtLbl"/>		
						</Label>
						<Label id="AcOpdet_LBL_SANCTION_AMOUNT" styleclass="ACop_LBL_accDetright"   ><mba:out name="SANCTION_AMT" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_LOAN_PERIOD_MONTHS" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_LOAN_PERIOD_MONTH" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.LoanPeriodLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_LOAN_PERIOD_MONTHS" styleclass="ACop_LBL_accDetright"   ><mba:out name="LOAN_PERIOD_MONTHS" object="cache"/> Months <mba:out name="LOAN_PERIOD_DAYS" object="cache"/> Days</Label>
					</Panel>

					<Panel id="AcOpdet_PNL_INSTALLMENT_AMT" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_INSTALLMENT_AMT"  styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.EMIAmountLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_INSTALLMENT_AMOUNT" styleclass="ACop_LBL_accDetright"   ><mba:out name="INSTALLMENT_AMT" object="cache"/></Label>
					</Panel>

					<Panel id="AcOpdet_PNL_NEXT_INSTALLMENT_DATE" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_NXT_INSTALLMENT_DATE" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.NextInstDateLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_NEXT_INSTALLMENT_DATE"  styleclass="ACop_LBL_accDetright"   ><mba:out name="NEXT_INSTALLMENT_DATE" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_INTEREST_RATE" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_INT_RATE" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.InterestRateLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_INTEREST_RATE" styleclass="ACop_LBL_accDetright"   ><mba:out name="INTEREST_RATE" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_OVERDUE_AMT" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_OVERDUE_AMT" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.OverDueAmtLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_OVERDUE_AMOUNT" styleclass="ACop_LBL_accDetright"   ><mba:out name="OVERDUE_AMT" object="cache"/></Label>
					</Panel>	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
				</Panel>
			
	
			
</Viewcontainer>