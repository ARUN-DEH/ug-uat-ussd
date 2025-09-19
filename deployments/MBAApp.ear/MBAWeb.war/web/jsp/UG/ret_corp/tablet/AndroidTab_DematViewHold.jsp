<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>

<Viewcontainer id="AndroidTab_OpAcDetail" layout="vertical" bgimagesrc="fb_login_bg.png">
		
	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              
		<%@ include file="AndroidTab_Header.jsp" %>
              
		<!-- Main Lower Panel -->
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
			
			<!-- Quick Links -->
			<%@ include file="AndroidTab_QuickLinks.jsp" %>
				
			<!--  Submenus -->
			<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">
                           
                           
                           <Label styleclass="ACop_LBL_submenuTitle" >Operative Accounts</Label>     
                           
                           <mba:forEach items="${VO_OPR_AC_LIST}" var="opraccounts" varStatus="position">
                           <Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
                                  
                                 <Button  id="AndroidTab_OpAcDetailUrlRq" name="AndroidTab_OpAcDetailUrlRq" type="button" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_OperativeAccountsUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${opraccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${opraccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${opraccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN" >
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
                           
                          
                           <mba:if test="${not empty(VO_DEP_AC_LIST)}">
                           
                           <Label styleclass="ACop_LBL_submenuTitle">Deposit Accounts</Label>        
                           
                           <mba:forEach items="${VO_DEP_AC_LIST}" var="depaccounts" varStatus="position">
                           <Panel  id="AcOpDetail__PNL_deposit" styleclass="ACop_PNL_submenuSP"  >
                                  
                                  <Button id="AndroidTab_DepAcDetailUrlRq" name="AndroidTab_DepAcDetailUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_DepositAccountsUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${depaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${depaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${depaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>"></Button>
                                  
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
                           
                            <mba:if test="${not empty(VO_LON_AC_LIST)}">
                           <Label styleclass="ACop_LBL_submenuTitle">Loan Accounts</Label>            
                           
                           <mba:forEach items="${VO_LON_AC_LIST}" var="lonaccounts"  varStatus="position">
                           <Panel id="AcOpDetail__PNL_loan" styleclass="ACop_PNL_submenuSP" >
                                  
                                  <Button id="AndroidTab_LoanAcDetailDisplayUrlRq" name="AndroidTab_LoanAcDetailDisplayUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_LoanAccountsUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${lonaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${lonaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${lonaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>"></Button>
                                   
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	<mba:message key="LoanAcDet.AccNo"/>: <mba:out value="${lonaccounts.accountNumber}" entity="ACCOUNTID"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	<mba:message key="LoanAcDet.AccBal"/>: <mba:out value="${lonaccounts.accountBalance}"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	<mba:message key="LoanAcDet.AccType"/>: <mba:out value="${lonaccounts.subAccountTypeToDescription}"/></Label> 
                                  
                                  <Line     styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           </mba:if>
                           
                           
                           <mba:if test="${not empty(DEMAT_ACCOUNTS)}">
                          <Label styleclass="ACop_LBL_submenuTitle">Demat Accounts</Label>           
                           
                           <mba:forEach items="${DEMAT_ACCOUNTS}" var="dematAccounts" varStatus="position">
                           <Panel id="AcOpDetail__PNL_demat" styleclass="ACop_PNL_submenuSP" >
                           
				           	 		<mba:choose>
                                  <mba:when test="${POSITION eq '0'}">
                                  	
                                  
                                  <mba:choose>
										<mba:when test="${position.index eq '0'}">
				            		 	<Button id="AcOpDetail_BTN_5" name="AcOpDetail_BTN_5"  type="button"  styleclass="ACop_PNL_submenuBTN11" value="details"  anchor="AndroidTab_DematViewHold&amp;CLICKED=ACC&amp;DRPDWN_AccountNumber=<mba:out value="${position.index}"/>" ></Button>
                                 
				           	 			</mba:when>
				            			<mba:otherwise>
				            		 	   <Button id="AcOpDetail_BTN_5" name="AcOpDetail_BTN_5"  type="button"  styleclass="ACop_PNL_submenuBTN" value="details"  anchor="AndroidTab_DematViewHold&amp;CLICKED=ACC&amp;DRPDWN_AccountNumber=<mba:out value="${position.index}"/>" ></Button>
                                
				            			</mba:otherwise>
				           	 		</mba:choose>
                                  </mba:when>
	                                  
					            <mba:otherwise>
					            	<mba:choose>
					            		<mba:when test="${POSITION eq position.index}">
					            			<Button id="AcOpDetail_BTN_5" name="AcOpDetail_BTN_5"  type="button"  styleclass="ACop_PNL_submenuBTN11" value="details"  anchor="AndroidTab_DematViewHold&amp;CLICKED=ACC&amp;DRPDWN_AccountNumber=<mba:out value="${position.index}"/>" ></Button>
					            		</mba:when>
					            		<mba:otherwise>
					            		 	 <Button id="AcOpDetail_BTN_5" name="AcOpDetail_BTN_5"  type="button"  styleclass="ACop_PNL_submenuBTN" value="details"  anchor="AndroidTab_DematViewHold&amp;CLICKED=ACC&amp;DRPDWN_AccountNumber=<mba:out value="${position.index}"/>" ></Button>
					            		 </mba:otherwise>
	                                </mba:choose>
					            </mba:otherwise>
					        </mba:choose>
                                  
                                                                    
                                  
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
                           <Panel id="AcOpDetail__PNL_cc" styleclass="ACop_PNL_submenuSP"  >
                                  
                                  <Button id="AcOpDetail_BTN_6" name="AcOpDetail_BTN_6" type="button" styleclass="ACop_PNL_submenuBTN"  
	value="<mba:out value="${position.index}"/>"  anchor="AndroidTab_CreditCardDetails&amp;CLICKED=ACC&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>" ></Button>
                                
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                 <mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/></Label>                                 
                                  
                                  <Line  styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />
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
				
				<Panel id="AcOpdet_PNL_btnPanel" styleclass="AcOp_PNL_ButtonPanel"   >
				 <!-- Panel for tabs -->
					
					
					 <!-- Tab - 1 (View Holding )-->
					 
					<Button id="OpAc_BTN_accEnq" name="OpAc_BTN_accEnq" styleclass="ButtonPaneLBTN_Style11"  type="button" anchor="AndroidTab_DematHolding&amp;TabValue=VIEW" >View Holding</Button><!--
								
					 Tab - 2 (Holding Enquiry) 
					-->
					<Button id="opAc_BTN_minStmt" name="opAc_BTN_minStmt" styleclass="ButtonPaneLBTN_Style2"  type="button" anchor="AndroidTab_DematHoldingEnqUrlRq&amp;TabValue=HOLD">Holding Enquiry</Button><!--
					
					 Tab - 3 (Transaction Status) 
					-->
					<Button id="opAc_BTN_tranHist" name="opAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style3"   type="button" anchor="AndroidTab_DematTxnUrlRq&amp;TabValue=TXNSTAT">Transaction Status</Button><!--
					
					 Tab - 4 (Bill Enquiry Details) 
					-->
					<Button id="opAc_BTN_tranHist" name="opAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style4"   type="button" anchor="AndroidTab_DematBillEnqUrlRq&amp;TabValue=BILLENQ">Bill Enquiry Details</Button><!--
					
					
					 Tab - 5(ISIN Enquiry) 
					-->
					<Button id="opAc_BTN_tranHist" name="opAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style5"  type="button" anchor="AndroidTab_DematISINEnqUrlRq&amp;TabValue=ISIN">ISIN Enquiry</Button>
					
													
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Generic_IMG_Below" />			
				</Panel>
				
				
				
				 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow"  layout="vertical" sepspacing="0" vscrollable="true" >
				
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>
					
				    <Label styleclass="BP_Label_right_demattxnstatus" >
					<mba:message key="DematViewHold.TotalholdLabel"/>
						</Label>
		
					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft"><mba:out name="HOLDING_AS_ON_DATE" object="cache"/></Label>
						<Label styleclass="ACop_LBL_accDetright"><mba:out name="TOTAL_VALUE" object="cache"/>&#160;<mba:out name="CURRENCY" object="cache"/></Label>
					</Panel>
			  
			  		<Panel styleclass="AcDem_PNL_OKBtn"  >
						<Button id="AcDemdet_BTN_ViewHold" name="AcDemdet_BTN_ViewHold" type="button" value="Login" styleclass="AcopTrans_BTN_OKMiddle"
							anchor="AndroidTab_DematViewDetail" bgimagesrc="secondary_action_grey.png"   >
							<mba:message key="DematViewHold.Button.ViewHoldDet"/>
						</Button>
					</Panel>		
					
				</Panel>
			</Panel> 
		
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
</Viewcontainer>