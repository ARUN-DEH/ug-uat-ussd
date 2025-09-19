<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_OpActDetailDisplay" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>					
									
					<Panel id="AcOpdet_PNL_ACCOUNTID" styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_ACCOUNTID" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="OpAcDet.ActNbrLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_ACCOUNT_ID" styleclass="ACop_LBL_accDetright"   >
							<mba:out value="${OPR_BALANCE.accountId}" entity="ACCOUNTID"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_accountNickName"  styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_NickName" styleclass="ACop_LBL_accDetleft"  >
							<mba:message key="OpAcDet.NckNameLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_accountNickName" styleclass="ACop_LBL_accDetright" ><mba:out value="${OPR_BALANCE.accountNickName}"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_accountStatus" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_accStatus" styleclass="ACop_LBL_accDetleft">
							<mba:message key="OpAcDet.StatusLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_accountStatus" styleclass="ACop_LBL_accDetright"><mba:out value="${OPR_BALANCE.accountStatus}"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_accountType" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_accType" styleclass="ACop_LBL_accDetleft">
							<mba:message key="OpAcDet.TypeLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_accountType" styleclass="ACop_LBL_accDetright"><mba:out value="${OPR_BALANCE.accountType}"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_AvlBal" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_AvlBal" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="OpAcDet.AvlBalLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_AvlBalance" styleclass="ACop_LBL_accDetright"   ><mba:out value="${OPR_BALANCE.availableBalance}"/></Label>
					</Panel>
				
					<Panel id="AcOpdet_PNL_ledgerBalance" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LbL_ledgBalance" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="OpAcDet.LegBalLbl"/>
						</Label>
						<Label id="AcOpdet_LbL_ledgerBalance" styleclass="ACop_LBL_accDetright"   ><mba:out value="${OPR_BALANCE.ledgerBalance}"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_amountType"  styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_amtType" styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="OpAcDet.AmtTypeLbl"/>
						</Label>
						<Label id="AcOpdet_LBL_amountType" styleclass="ACop_LBL_accDetright"   ><mba:out value="${OPR_BALANCE.amountType}"/></Label>
					</Panel>
					<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
					<mba:mbparam/>	
					
				</Panel>
	
	

</Viewcontainer>
