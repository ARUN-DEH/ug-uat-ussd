<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DepActDetailDisplay" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

				

				 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						
						<mba:Help/>
					
					</Panel>
					
					
						<!-- commented for new Testing -->
					
									
					<Panel id="AcOpdet_PNL_ACCOUNTID" styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_ACCOUNT_NUMBER" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.ActNbrLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_ACCOUNTID" styleclass="ACop_LBL_accDetright">
							<mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/>
				</Label>		
					</Panel>
					
					<Panel id="AcOpdet_PNL_ACCOUNT_NICKNAME" styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_NICKNAME" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.NckNameLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_ACCOUNT_NICKNAME" styleclass="ACop_LBL_accDetright"  ><mba:out name="ACCOUNT_NICKNAME" object="cache" /></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_ACCOUNT_Status" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_AccStatus" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.StatusLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_ACCOUNT_Status" styleclass="ACop_LBL_accDetright"   ><mba:out name="ACCOUNT_STATUS" object="cache" /></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_ACCOUNT_TYPE" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_AccType" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.TypeLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_ACCOUNT_TYPE" styleclass="ACop_LBL_accDetright"   ><mba:out name="ACCOUNT_TYPE_DESCRIPTION" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_LEDGER_BAL" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_LedgerBalance" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.LedgBalLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_LEDGER_BAL" styleclass="ACop_LBL_accDetright"   ><mba:out name="LEDGER_BAL" object="cache"/></Label>
					</Panel>
				
					
					<Panel id="AcOpdet_PNL_AMOUNT_TYPE" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_AmountType" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.AmtTypeLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_AMOUNT_TYPE" styleclass="ACop_LBL_accDetright"   ><mba:out name="AMOUNT_TYPE" object="cache"/></Label>
					</Panel>
						
					<Panel id="AcOpdet_PNL_DEPOSIT_AMOUNT" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_DepAmt" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.DepAmtLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_DEPOSIT_AMOUNT" styleclass="ACop_LBL_accDetright"   ><mba:out name="DEPOSIT_AMOUNT" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_PERIOD_MONTHS" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_Tenure" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.TenureLbl"/>(Months &amp; Days)
						</Label>
						<Label id="AcOpdet_LBL_DEP_PERIOD_MONTHS" styleclass="ACop_LBL_accDetright"   ><mba:out name="DEP_PERIOD_MONTHS" object="cache"/> Months <mba:out name="DEP_PERIOD_DAYS" object="cache"/> Days</Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_MATURITY_AMOUNT" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_MatAmt" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.MatAmtLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_MATURITY_AMOUNT" styleclass="ACop_LBL_accDetright"   ><mba:out name="MATURITY_AMOUNT" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_DEP_MATURITY_Date" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_MatDate" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.MatDateLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_DEP_MATURITY_Date" styleclass="ACop_LBL_accDetright"   ><mba:out name="MATURITY_DATE" object="cache"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_INTEREST_RATE" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_PNL_IntRate" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="DepAcDet.IntRateLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_INTEREST_RATE" styleclass="ACop_LBL_accDetright"   ><mba:out name="INTEREST_RATE" object="cache"/></Label>
					</Panel>	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
				</Panel>
			
	
			
</Viewcontainer>