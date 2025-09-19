<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_LoanAcDetail" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0"  >
              
		<%@ include file="AndroidTab_Header.jsp" %>

		<!-- Main Lower Panel -->
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
			
			<!-- Quick Links -->
			<%@ include file="AndroidTab_QuickLinks.jsp" %>

				
			<!--  Submenus -->
			<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">
                           
                             <mba:if test="${not empty(VO_OPR_AC_LIST)}">
                           <Label styleclass="ACop_LBL_submenuTitle" >Operative Accounts</Label>     
                           
                           <mba:forEach items="${VO_OPR_AC_LIST}" var="opraccounts" varStatus="position">
                           <Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
                                  
                                 <Button  id="AndroidTab_OpAcDetailDisplayUrlRq" name="AndroidTab_OpAcDetailDisplayUrlRq" type="button" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_OperativeAccountsUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${opraccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${opraccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${opraccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN" >
                                  </Button>
                                  
                                 <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	<mba:message key="OpAcDet.AccNo"/>: <mba:out value="${opraccounts.accountNumber}" entity="ACCOUNTID"/>
                                  </Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	<mba:message key="OpAcDet.AccBal"/>: <mba:out value="${opraccounts.accountBalance}"/>
                                  </Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	<mba:message key="OpAcDet.AccType"/>: <mba:out value="${opraccounts.subAccountTypeToDescription}"/>
                                  </Label> 
                                  
                                  <Line  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           </mba:if>
                          
                           <mba:if test="${not empty(VO_DEP_AC_LIST)}">
                           
                           <Label styleclass="ACop_LBL_submenuTitle">Deposit Accounts</Label>        
                           
                           <mba:forEach items="${VO_DEP_AC_LIST}" var="depaccounts" varStatus="position">
                           <Panel  id="AcOpDetail__PNL_deposit" styleclass="ACop_PNL_submenuSP"  >
                                  
                                  <Button id="AndroidTab_DepAcDetailUrlRq" name="AndroidTab_DepAcDetailUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_DepositAccountsUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${depaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${depaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${depaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>"></Button>
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	<mba:message key="DepAcDet.AccNo"/>: <mba:out value="${depaccounts.accountNumber}" entity="ACCOUNTID"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	<mba:message key="DepAcDet.AccBal"/>: <mba:out value="${depaccounts.accountBalance}"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	<mba:message key="DepAcDet.AccType"/>: <mba:out value="${depaccounts.subAccountTypeToDescription}"/></Label> 
                                  
                                  <Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           </mba:if>
                           
                           <Label styleclass="ACop_LBL_submenuTitle">Loan Accounts</Label>            
                           
                           <mba:forEach items="${VO_LON_AC_LIST}" var="lonaccounts"  varStatus="position">
                           <Panel id="AcOpDetail__PNL_loan" styleclass="ACop_PNL_submenuSP" >
                             <mba:choose>
                                  <mba:when test="${POSITION eq '0'}">
                                  	
                                  	
                                  	<mba:choose>
										<mba:when test="${position.index eq '0'}">
				            		 	<Button id="AndroidTab_LoanAcDetailDisplayUrlRq" name="AndroidTab_LoanAcDetailDisplayUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN11" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_LoanAcDetailDisplayUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${lonaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${lonaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${lonaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>"></Button>
                                 
				           	 			</mba:when>
				            			<mba:otherwise>
				            		 	  <Button id="AndroidTab_LoanAcDetailDisplayUrlRq" name="AndroidTab_LoanAcDetailDisplayUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_LoanAcDetailDisplayUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${lonaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${lonaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${lonaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>"></Button>
                                
				            			</mba:otherwise>
				           	 		</mba:choose>
                                  </mba:when>
	                                  
					            <mba:otherwise>
					            	<mba:choose>
					            		<mba:when test="${POSITION eq position.index}">
					            			<Button id="AndroidTab_LoanAcDetailDisplayUrlRq" name="AndroidTab_LoanAcDetailDisplayUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN11" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_LoanAcDetailDisplayUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${lonaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${lonaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${lonaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>"></Button>
					            		</mba:when>
					            		<mba:otherwise>
					            		 	 <Button id="AndroidTab_LoanAcDetailDisplayUrlRq" name="AndroidTab_LoanAcDetailDisplayUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_LoanAcDetailDisplayUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${lonaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${lonaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${lonaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>"></Button>
					            		 </mba:otherwise>
	                                </mba:choose>
					            </mba:otherwise>
					        </mba:choose>
				           	 
				          
                                  
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	<mba:message key="LoanAcDet.AccNo"/>: <mba:out value="${lonaccounts.accountNumber}" entity="ACCOUNTID"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	<mba:message key="LoanAcDet.AccBal"/>: <mba:out value="${lonaccounts.accountBalance}"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	<mba:message key="LoanAcDet.AccType"/>: <mba:out value="${lonaccounts.subAccountTypeToDescription}"/></Label> 
                                  
                                  <Line     styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           
                           
                           <mba:if test="${not empty(DEMAT_ACCOUNTS)}">
                           <Label styleclass="ACop_LBL_submenuTitle">DEMAT Accounts</Label>           
                           
                           <mba:forEach items="${DEMAT_ACCOUNTS}" var="dematAccounts" varStatus="position">
                           <Panel id="AcOpDetail__PNL_demat" styleclass="ACop_PNL_submenuSP" >
                                  
                                  <Button id="AcOpDetail_BTN_5" name="AcOpDetail_BTN_5" type="button"  styleclass="ACop_PNL_submenuBTN" value="details"  anchor="AndroidTab_DematView&amp;CLICKED=ACC&amp;DRPDWN_AccountNumber=<mba:out value="${position.index}"/>" ></Button>
                                  <!-- <Image imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	<mba:message key="DemAcDet.AccNo"/>: <mba:out value="${dematAccounts.accNo}" entity="ACCOUNTID"/></Label>
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	<mba:message key="DemAcDet.AccType"/>: <mba:out value="${dematAccounts.accType}"/></Label> 
                                  
                                  <Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                     	   </mba:forEach>
                     	   </mba:if>
                           
                           <mba:if test="${not empty(CC_ACCOUNTS)}">
                           <Label styleclass="ACop_LBL_submenuTitle">Credit Card</Label>        
                           
                           <mba:forEach items="${CC_ACCOUNTS}" var="ccSummary" varStatus="position">
                           <Panel id="AcOpDetail__PNL_cc"    styleclass="ACop_PNL_submenuSP"  >
                                  
                                  <Button id="AcOpDetail_BTN_6" name="AcOpDetail_BTN_6" type="button" styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>"  anchor="AndroidTab_CreditCardDetails&amp;CLICKED=ACC&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>" ></Button>
                                  <!-- <Image imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	 <mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/></Label>
                                 
                                  
                                  <Line   styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach>
                           </mba:if>
                           
                           <Panel id="AcOpDetail__PNL_cc"    styleclass="ACop_PNL_submenuSP"  >    
                                    
				            	<Button id="AcOpDetail_BTN_7" name="AcOpDetail_BTN_7" type="button" styleclass="ACop_PNL_submenuBTN" value="AcOpDetail_BTN_7"  anchor="AndroidTab_eStatement&amp;CLICKED=ACC"></Button>
				            	 <Label  styleclass="ACop_LBL_submenuTitle" >eStatement</Label>                            
				         		<Line   styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />
                           </Panel>
                           
			</Panel>
	
			
			<!-- Right Panel Top -->
			<Panel id="AcOpdet_PNL_DetailContainer"   styleclass="ACop_PNL_RightPanel" layout="vertical"  sepspacing="0"  >
				
				
				<!-- Button Pane -->
				
				<Panel id="AcOpdet_PNL_btnPanel"  styleclass="AcOp_PNL_ButtonPanel" >
				 <!-- Panel for tabs -->
					
					
					<!-- Tab - 1 (Accounts Enquiry) -->			
					<Image styleclass="Generic_BTN_Image1" imagesrc="tab_selected_btn.png" umeenabled="false" />
					<Button id="OpAc_BTN_accEnq"  name="OpAc_BTN_accEnq" styleclass="ButtonPaneLBTN_Style11"  type="button" anchor="AndroidTab_LoanAcDisplayUrlRq&amp;TabValue=ACCTSTMT" >
						<mba:message key="LoanAcDet.Button.AccountsDetails"/>
					</Button>
								
					<!-- Tab - 2 (Mini Statement) -->
					<Image styleclass="Generic_BTN_Image2" imagesrc="tab_unselected.png" umeenabled="false" />
					<Button id="opAc_BTN_minStmt" name="opAc_BTN_minStmt" styleclass="ButtonPaneLBTN_Style2"  type="button" anchor="AndroidTab_LoanAccountMiniStmtRq&amp;TabValue=MINISTMT">
						<mba:message key="LoanAcDet.Button.MiniStatement"/>
					</Button>
					
					<!-- Tab - 3 (Transaction History) -->
					<Image styleclass="Generic_BTN_Image3" imagesrc="tab_unselected.png" umeenabled="false" />
					<Button id="opAc_BTN_tranHist" name="opAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style3"  type="button" anchor="AndroidTab_LoanAccountTransactionHistoryCriteriaRq&amp;TabValue=TXNHIST">
						<mba:message key="LoanAcDet.Button.TransactionHistory"/>
					</Button>
					
													
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Generic_IMG_Below"/>			
				</Panel>
				
				 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
				
					<Panel styleclass="HelpImg_PNL_generic" >
				<mba:Help/>
					</Panel>

					
						<!-- commented for new Testing -->						
					

					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.ActNbrLbl"/>							
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   >
							<mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/></Label>						
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.NckNameLbl"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright"  ><mba:out name="ACCOUNT_NICKNAME" object="cache" /></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.StatusLbl"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="ACCOUNT_STATUS" object="cache"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.TypeLbl"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="ACCOUNT_TYPE_DESCRIPTION" object="cache"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.AmtTypeLbl"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="AMOUNT_TYPE" object="cache"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.AvlBalLbl"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="AVAILABLE_BAL" object="cache"/></Label>
					</Panel>
				
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.LoanSancDateLbl"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="SANCTION_DATE" object="cache"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.SanctionedAmtLbl"/>							
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="SANCTION_AMT" object="cache"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.LoanPeriodLbl"/>							
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="LOAN_PERIOD_MONTHS" object="cache"/> Months <mba:out name="LOAN_PERIOD_DAYS" object="cache"/> Days</Label>
					</Panel>

					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.EMIAmountLbl"/>	
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="INSTALLMENT_AMT" object="cache"/></Label>
					</Panel>

					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.NextInstDateLbl"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="NEXT_INSTALLMENT_DATE" object="cache"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.InterestRateLbl"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="INTEREST_RATE" object="cache"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   >
							<mba:message key="LoanAcDet.OverDueAmtLbl"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright"   ><mba:out name="OVERDUE_AMT" object="cache"/></Label>
					</Panel>	
					
				</Panel>
			</Panel> 
		
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
</Viewcontainer>
