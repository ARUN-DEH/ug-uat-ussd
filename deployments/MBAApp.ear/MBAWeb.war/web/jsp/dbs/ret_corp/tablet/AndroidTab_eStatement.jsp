<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_eStatement" layout="vertical" bgimagesrc="fb_login_bg.png">

 <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
             

<%@ include file="AndroidTab_Header.jsp" %>

	<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
            <!-- Quick Links -->
            


		 <%@ include file="AndroidTab_QuickLinks.jsp" %>  

			<!-- Submenus -->
<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">
                           
                            <mba:if test="${not empty(VO_OPR_AC_LIST)}">
                           <Label styleclass="ACop_LBL_submenuTitle" >	<mba:message key="AccSubMenu.OpAccLbl" /></Label>     
                           
                           <mba:forEach items="${VO_OPR_AC_LIST}" var="opraccounts" varStatus="position">
                           <Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
                                  
                            
									
				            		 	
				           	 			
				            			
				            		 	<Button  id="AndroidTab_OpAcDetailUrlRq" name="AndroidTab_OpAcDetailUrlRq"  type="button" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_OperativeAccountsUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${opraccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${opraccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${opraccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN" >
                                  </Button>
				            			
				           	 
           	 
                                 
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	Account Number: <mba:out value="${opraccounts.accountNumber}" entity="ACCOUNTID"/>
                                  </Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	Account Balance: <mba:out value="${opraccounts.accountBalance}"/>
                                  </Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	Account Type: <mba:out value="${opraccounts.subAccountTypeToDescription}"/>
                                  </Label> 
                                  
                                  <Line  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           
                          </mba:if>
                           <mba:if test="${not empty(VO_DEP_AC_LIST)}">
                           
                           <Label styleclass="ACop_LBL_submenuTitle">Deposit Accounts</Label>        
                           
                           <mba:forEach items="${VO_DEP_AC_LIST}" var="depaccounts" varStatus="position">
                           <Panel  id="AcOpDetail__PNL_deposit" styleclass="ACop_PNL_submenuSP"  >
                                  
                                  <Button id="AndroidTab_DepAcDetailUrlRq" name="AndroidTab_DepAcDetailUrlRq"  type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_DepositAccountsUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${depaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${depaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${depaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>"></Button>
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	Account Number: <mba:out value="${depaccounts.accountNumber}" entity="ACCOUNTID"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	Account Balance: <mba:out value="${depaccounts.accountBalance}"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	Account Type: <mba:out value="${depaccounts.subAccountTypeToDescription}"/></Label> 
                                  
                                  <Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           </mba:if>
                           
                            <mba:if test="${not empty(VO_LON_AC_LIST)}">
                           <Label styleclass="ACop_LBL_submenuTitle">Loan Accounts</Label>            
                           
                           <mba:forEach items="${VO_LON_AC_LIST}" var="lonaccounts"  varStatus="position">
                           <Panel id="AcOpDetail__PNL_loan" styleclass="ACop_PNL_submenuSP" >
                                  
                                  <Button id="AndroidTab_LoanAcDetailDisplayUrlRq" name="AndroidTab_LoanAcDetailDisplayUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_LoanAccountsUrlRq&amp;CLICKED=ACC&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${lonaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${lonaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${lonaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;POSITION=<mba:out value="${position.index}"/>"></Button>
                                  <!-- <Image imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	Account Number: <mba:out value="${lonaccounts.accountNumber}" entity="ACCOUNTID"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	Account Balance: <mba:out value="${lonaccounts.accountBalance}"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	Account Type: <mba:out value="${lonaccounts.subAccountTypeToDescription}"/></Label> 
                                  
                                  <Line     styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           </mba:if>
                           
                           <mba:if test="${not empty(DEMAT_ACCOUNTS)}">
                          <Label styleclass="ACop_LBL_submenuTitle">DEMAT Accounts</Label>           
                           
                           <mba:forEach items="${DEMAT_ACCOUNTS}" var="dematAccounts" varStatus="position">
                           <Panel id="AcOpDetail__PNL_demat" styleclass="ACop_PNL_submenuSP" >
                                  
                                  <Button id="AcOpDetail_BTN_5" name="AcOpDetail_BTN_5"  type="button"  styleclass="ACop_PNL_submenuBTN" value="details"  anchor="AndroidTab_DematView&amp;CLICKED=ACC&amp;DRPDWN_AccountNumber=<mba:out value="${position.index}"/>" ></Button>
                                  <!-- <Image imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	Account Number: <mba:out value="${dematAccounts.accNo}" entity="ACCOUNTID"/></Label>
                                  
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
                                    
				            	<Button id="AcOpDetail_BTN_7" name="AcOpDetail_BTN_7" type="button" styleclass="ACop_PNL_submenuBTN11" value="AcOpDetail_BTN_7"  anchor="AndroidTab_eStatement&amp;CLICKED=ACC"></Button>
                                <Label  styleclass="ACop_LBL_submenuTitle" >eStatement</Label>                    
                                  <Line   styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />
                           </Panel>
                           
                           
                           
			</Panel>		
									 
			<!-- Right Panel Top -->
			<Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				<!-- Button Panel -->

					<Panel id="AcTransfer_PNL_btnPanel" layout="Horizontal" sepspacing="0" bgcolor="#A5A5A5"
				styleclass="ButtonPaneL_Style"  >
					
			
					
					
			<Label styleclass="AcDem_LBL_HoldISINleft">
							eStatements
						</Label>
				</Panel>

				<!-- <Line styleclass="ACop_LINE_line" linecolor="#0000ff" width="100%" 
					/> -->

				<!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
				
				

				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>
					
					 <Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label styleclass="AcDem_LBL_HoldISINleft">
							Statement Type
						</Label>

						<Select id="STMT_TYPE" name="STMT_TYPE" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
						<mba:forEach items="${STMT_TYPE_VO}" var="stmtType" >
						
						
						  <Option value="<mba:out value="${stmtType.code}"/>"
				            
				            selected="1">
				  
				    	      <mba:out value="${stmtType.description}"/>
				    	        </Option>
								
								</mba:forEach> 
						</Select>

					</Panel>
					
					  <Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label styleclass="AcDem_LBL_HoldISINleft">
							Account Number
						</Label>

						<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
							<Option value="-1" selected="1">
								Select
								
								</Option>
								<Option value="ALL">
								All
								
								</Option>
								<mba:out name="ESTMT_ACCOUNT_ID" object="cache" />
						</Select>

					</Panel>
					
					
					
					
					
			<Panel id="AcOpdet_PNL_DateRange" styleclass="TwoColumn_LBL_generic" layout="horizontal"  sepspacing="0" >
			<Label id="AcOpdet_LBL_DateRange" styleclass="AcDem_LBL_HoldISINleft"  >
			Date Range:
			</Label>
									
			<Date id="txnSrcFromDate" name="txnSrcFromDate"  styleclass="AcDem_DATE_DematTxn" format="<mba:message key="MBTab_DateFormat"/>" >
				${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
			</Date>
						 
			
			<Date id="txnSrcToDate" name="txnSrcToDate" marginleft="5%"  styleclass="AcDem_DATE_DematTxnright" format="<mba:message key="MBTab_DateFormat"/>" >
			${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
			</Date>
		
			</Panel>	
					
				
				
	<Panel id="line" styleclass="Transfers_Panel_Components">
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
				</Panel>
					
		<Panel id="buttons" styleclass="Transfers_Panel_Components" layout="horizontal" sepspacing="0"  >

			<Button id="CancelButton" name="CancelButton" type="button" bgimagesrc="secondary_action_grey.png" value="CancelButton" anchor="AndroidTab_eStatement"  styleclass="Button_rightGrey_TransferMain">
				Reset
			</Button>
			
			<Button id="eStatementSubmitRq" name="eStatementSubmitRq" type="submit" value="eStatementSubmitRq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
			Go
			</Button>
		
		</Panel>
				
					
				
					
				</Panel>
			</Panel>

		</Panel>
	</Panel>
	
	
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	

	
	<mba:mbparam/>
</Viewcontainer>