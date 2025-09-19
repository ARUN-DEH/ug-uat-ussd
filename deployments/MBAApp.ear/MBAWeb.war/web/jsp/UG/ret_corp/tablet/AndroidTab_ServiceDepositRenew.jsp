<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceDepositRenew" layout="vertical" bgimagesrc="fb_login_bg.png">

	<c:set var="selectedaccindex"  value="${requestScope['UI_CACHE_MANAGER'].cache['ACCOUNT_IDX']}" />

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
			<%@ include file="AndroidTab_Header.jsp" %>  

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>

		<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">
		
				<Label styleclass="ACop_LBL_submenuTitle" >
					<mba:message key="Service.Request.Operative.Accounts"/>
				</Label>
				<mba:if test="${not empty(VO_OPR_AC_LIST)}">
					<mba:forEach items="${VO_OPR_AC_LIST}" var="opraccounts" varStatus="position">
						<Panel  id="AcOpDetail__PNL_operative" styleclass="ACop_PNL_submenuSP" >
						     <mba:choose>
								<mba:when test="${position.index eq '0' && CLICKED eq 'SROPENOPACC'}">
									<Button  id="AndroidTab_ServiceOpenAccount" name="AndroidTab_ServiceOpenAccount" type="button" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_ServiceOA&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${opraccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${opraccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${opraccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;CLICKED=SROPENOPACC" styleclass="ACop_PNL_submenuBTN11" ></Button>           	 			
								</mba:when>
			           			<mba:otherwise>
			           		 		<Button  id="AndroidTab_ServiceOpenAccount" name="AndroidTab_ServiceOpenAccount" type="button" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_ServiceOA&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${opraccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${opraccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${opraccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;CLICKED=SROPENOPACC" styleclass="ACop_PNL_submenuBTN" ></Button>
			           			</mba:otherwise>
						     </mba:choose>
						     
							<Label  styleclass="ACop_LBL_submenuAcc1" >
								<mba:message key="Service.Request.Account.Numbers"/> <mba:out value="${opraccounts.accountNumber}" entity="ACCOUNTID"/>
							</Label>
							
							<Label  styleclass="ACop_LBL_submenuAcc2" >
								<mba:message key="Service.Request.Account.Balance"/> <mba:out value="${opraccounts.accountBalance}"/>
							</Label>
							
							<Label  styleclass="ACop_LBL_submenuAcc3" >
								<mba:message key="Service.Request.Account.Type"/> <mba:out value="${opraccounts.subAccountTypeToDescription}"/>
							</Label>
		
							<Line  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
						</Panel>
					</mba:forEach>
				</mba:if>
		
				
				<mba:if test="${not empty(VO_DEP_AC_LIST)}">
				<Label styleclass="ACop_LBL_submenuTitle">
					<mba:message key="Service.Request.Deposit.Accounts"/>						
				</Label>
					<mba:forEach items="${VO_DEP_AC_LIST}" var="depaccounts" varStatus="position">
						<Panel  id="AcOpDetail__PNL_deposit" styleclass="ACop_PNL_submenuSP"  >
							<mba:choose>
								<mba:when test="${position.index eq '0' && CLICKED eq 'SRDEPRENEW'}">
									<Button id="AndroidTab_DepAcDetailUrlRq" name="AndroidTab_DepAcDetailUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN11" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_ServiceDepositRenewSelUrlRq&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${depaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${depaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${depaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;CLICKED=SRDEPRENEW"></Button>           	 			
								</mba:when>
			           			<mba:otherwise>
			           		 		<Button id="AndroidTab_DepAcDetailUrlRq" name="AndroidTab_DepAcDetailUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_ServiceDepositRenewSelUrlRq&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${depaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${depaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${depaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;CLICKED=SRDEPRENEW"></Button>
			           			</mba:otherwise>
						     </mba:choose>
							<Label  styleclass="ACop_LBL_submenuAcc1" >
							<mba:message key="Service.Request.Account.Numbers"/> <mba:out value="${depaccounts.accountNumber}" entity="ACCOUNTID"/></Label>
							<Label  styleclass="ACop_LBL_submenuAcc2" >
								<mba:message key="Service.Request.Account.Balance"/> <mba:out value="${depaccounts.accountBalance}"/></Label>
							<Label  styleclass="ACop_LBL_submenuAcc3" >
								<mba:message key="Service.Request.Account.Type"/> <mba:out value="${depaccounts.subAccountTypeToDescription}"/></Label> 
							<Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
						</Panel>
					</mba:forEach>		
				</mba:if>
		
				<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
				
					<Panel  id="AcOpDetail__PNL_request"   styleclass="ACop_PNL_submenuSP_Main"   >                                  
						<mba:choose>
							<mba:when test="${CLICKED eq 'SRLOANAPPLY'}">		
			               	<Button id="AcOpDetail_BTN_3" name="AcOpDetail_BTN_3" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_ServiceLoanAccountsSelUrlRq"></Button>
								<Label id="LBL_LoanApply" styleclass="ACop_LBL_submenuTitle">
									<mba:message key="Service.Request.Loan.Accounts"/>
								</Label>						 
					        </mba:when>		               
					        <mba:otherwise>
			               	<Button id="AcOpDetail_BTN_3" name="AcOpDetail_BTN_3" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_ServiceLoanAccountsSelUrlRq"></Button>
								<Label id="LBL_LoanApply" styleclass="ACop_LBL_submenuTitle">
									<mba:message key="Service.Request.Loan.Accounts"/>
								</Label>	
								 		
					        </mba:otherwise>
					        <Line styleclass="ACop_LINE_line"/>
					   	</mba:choose> 
		        	</Panel> 
				<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
				
				<Panel  id="AcOpDetail__PNL_request"   styleclass="ACop_PNL_submenuSP_Main"   >
					<mba:choose>
						<mba:when test="${CLICKED eq 'CREAPPLY' or CLICKED eq 'CRELINK' or CLICKED eq 'CREDELINK' or CLICKED eq 'CRELOST' or CLICKED eq 'CRECGLM'}">		
							<Button id="AcOpDetail_BTN_4" name="AcOpDetail_BTN_4" type="button" value="details" anchor="AndroidTab_ServiceCreditCardApplySelURLRq&amp;menuId=APLYCC&amp;CLICKED=CREAPPLY" styleclass="ACop_PNL_submenuBTN11"></Button>
								<Label id="LBL_CCApply" styleclass="ACop_LBL_submenuTitle">
									<mba:message key="ServiceReq.CCApplyCard.LBLCreditCards"/>
								</Label> 						
											
				        </mba:when>		               
				        <mba:otherwise>
							<Button id="AcOpDetail_BTN_4" name="AcOpDetail_BTN_4" type="button" value="details" anchor="AndroidTab_ServiceCreditCardApplySelURLRq&amp;menuId=APLYCC&amp;CLICKED=CREAPPLY" styleclass="ACop_PNL_submenuBTN"></Button>
								<Label id="LBL_CCApply" styleclass="ACop_LBL_submenuTitle">
									<mba:message key="ServiceReq.CCApplyCard.LBLCreditCards"/>
								</Label> 						
											
				        </mba:otherwise>
				        <Line styleclass="ACop_LINE_line"/>
				   	</mba:choose> 
		        </Panel>
		        		
				<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
		
		        <Panel  id="AcOpDetail__PNL_request"   styleclass="ACop_PNL_submenuSP_Main"   >        
		        	<mba:choose>
						<mba:when test="${CLICKED eq 'SRACCSTMT'}">		
		               	<Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_ServiceStatementRequestDetailURLRq" ></Button> 
			                <Label  styleclass="ACop_LBL_submenuTitle" >
			                	<mba:message key="ServiceRq.AcctSTMT.LBLAcctSTMT"/>
			                </Label>
				        </mba:when>		               
				        <mba:otherwise>
		               	<Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_ServiceStatementRequestDetailURLRq" ></Button> 
			                <Label  styleclass="ACop_LBL_submenuTitle" >
			                	<mba:message key="ServiceRq.AcctSTMT.LBLAcctSTMT"/>
			                </Label>
				        </mba:otherwise>
				         <Line styleclass="ACop_LINE_line"/>
				   	</mba:choose>        
		        </Panel>
		
		         <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
		        
		        <Panel  id="AcOpDetail__PNL_status"   styleclass="ACop_PNL_submenuSP_Main"   >
		             <mba:choose>
						<mba:when test="${CLICKED eq 'SRREQSTATUS'}">		
		               	<Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_ServiceStatementRequestDetailURLRq&amp;menuId=RSREQ" ></Button> 
			               	<Label  styleclass="ACop_LBL_submenuTitle" >
			               		<mba:message key="ServiceRq.ReqStatus.LBLReqStatus"/>
			               	</Label>                                 
				        </mba:when>		               
				        <mba:otherwise>
		               	<Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_ServiceRequestStatusDetailURLRq&amp;menuId=RSREQ" ></Button>               	 
			               	<Label  styleclass="ACop_LBL_submenuTitle" >
			               		<mba:message key="ServiceRq.ReqStatus.LBLReqStatus"/>
			               	</Label>                                 
				        </mba:otherwise>
				         <Line styleclass="ACop_LINE_line"/>
				   	</mba:choose>  
		        </Panel>
		</Panel>			
	<!-- Right Panel Top -->                           
			<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				<Panel id="AcService_PNL_btnPanel" styleclass="BlueImage_Style" bgimagesrc="tab_unselected.png"  layout="horizontal" sepspacing="0">

					<!-- Tab - 1 (Deposit Account Open) -->
						<c:set var="FDOFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_FLAG']}" />
						<c:set var="FDOpen"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_OPEN']}" />
							<c:if test="${FDOFlag=='1'}">
		<c:if test="${FDOpen=='Y'}">	
		             <mba:choose>
						<mba:when test="${CLICKED eq 'SRDEPACC'}">		
							<Button id="ServiceAc_BTN_openAcc" name="ServiceAc_BTN_openAcc" anchor="AndroidTab_ServiceDepositOpenUrlRq&amp;TYPE=DEP&amp;CLICKED=SRDEPACC&amp;menuId=FDOPEN" styleclass="General_ButtonPaneLBTN11" type="button">
								<mba:message key="Service.Request.Open.Account"/>
							</Button>
				        </mba:when>		               
				        <mba:otherwise>
							<Button id="ServiceAc_BTN_openAcc" name="ServiceAc_BTN_openAcc" anchor="AndroidTab_ServiceDepositOpenUrlRq&amp;TYPE=DEP&amp;CLICKED=SRDEPACC&amp;menuId=FDOPEN" styleclass="General_ButtonPaneLBTN" type="button">
								<mba:message key="Service.Request.Open.Account"/>
							</Button>
				        </mba:otherwise>
				    </mba:choose>		
				   	</c:if>
				   	</c:if>			

					<!-- Tab - 2 (Accounts Renewal) -->
						<c:set var="FDRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_FLAG']}" />
						<c:set var="FDRenewal"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_RENEWAL']}" />
									<c:if test="${FDRFlag=='1'}">
		<c:if test="${FDRenewal=='Y'}">	
		             <mba:choose>
						<mba:when test="${CLICKED eq 'SRDEPRENEW'}">		
							<Button id="ServiceAc_BTN_AccRen" name="ServiceAc_BTN_AccRen" styleclass="General_ButtonPaneLBTN11" type="button" anchor="AndroidTab_ServiceDepositRenewUrlRq&amp;TYPE=DEP&amp;CLICKED=SRDEPRENEW&amp;menuId=FDRE">
								<mba:message key="Service.Request.Account.Renewal"/>
							</Button>
				        </mba:when>		               
				        <mba:otherwise>
							<Button id="ServiceAc_BTN_AccRen" name="ServiceAc_BTN_AccRen" styleclass="General_ButtonPaneLBTN" type="button" anchor="AndroidTab_ServiceDepositRenewUrlRq&amp;TYPE=DEP&amp;CLICKED=SRDEPRENEW&amp;menuId=FDRE">
								<mba:message key="Service.Request.Account.Renewal"/>
							</Button>
				        </mba:otherwise>
				    </mba:choose>		
				   	</c:if>
				   	</c:if>			

					<!-- Tab - 3 (Break Account) -->
							<c:set var="FDBFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_FLAG']}" />
						<c:set var="FDBreak"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_BREAK']}" />
									<c:if test="${FDBFlag=='1'}">
		<c:if test="${FDBreak=='Y'}">	
		             <mba:choose>
						<mba:when test="${CLICKED eq 'SRDEPBREAK'}">		
							<Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="General_ButtonPaneLBTN11" type="button" anchor="AndroidTab_ServiceDepositBreakUrlRq&amp;TYPE=DEP&amp;menuId=FDB&amp;CLICKED=SRDEPBREAK">
								<mba:message key="Service.Request.Break.Account"/>
							</Button>
				        </mba:when>		               
				        <mba:otherwise>
							<Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="General_ButtonPaneLBTN" type="button" anchor="AndroidTab_ServiceDepositBreakUrlRq&amp;TYPE=DEP&amp;menuId=FDB&amp;CLICKED=SRDEPBREAK">
								<mba:message key="Service.Request.Break.Account"/>
							</Button>
				        </mba:otherwise>
				   	</mba:choose>
				   	
					</c:if>
					</c:if>
				</Panel>

					

				<Panel id="AcService_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_ServiceHeading">
							<mba:message key="Service.Request.Renew.Fixed.Deposit"/> 
						</Label>
					</Panel>
					
					<Panel id="Acc_number" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Service.Request.Account.Number"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetright">							
							    <mba:out value="${ValueObject2[0].accountNumber}" entity="ACCOUNTID" />							
						</Label>
					</Panel>

					<Panel id="OpenHeadingSmall" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_ServiceHeadingSmall">
							<mba:message key="Open.Deposit.Renewal.Instruction"/>
						</Label>
					</Panel>

				

					<Panel id="Details"  styleclass="ServiceType_Panel_Components_Radio_Details" layout="horizontal">
					
					<Label styleclass="ACop_LBL_accDetleftDet" >
												<mba:message key="Open.Deposit.Renewal.Type"/>
						</Label>


						<Panel id="DetailsOptions"  layout="vertical" sepspacing="0" styleclass="ServiceType_Panel_Components_Radio_Details_Opt" >
				
							<Panel id="DetailsOne"  layout="horizontal" sepspacing="0" styleclass="Transfers_Panel_Components_Radio_In">
								<Input type="radio" id="RENEWAL" name="RENEWAL"  value="A" checked="1" styleclass="Transfer_radio_right_date" />								
								<Label styleclass="ACop_LBL_accDetleft"  >
									<mba:message key="Open.Deposit.Renewal.Interest.Principal"/>
								</Label>
							</Panel>

							<Panel id="DetailsTwo"  layout="horizontal" sepspacing="0" styleclass="Transfers_Panel_Components_Radio_In">
								<Input type="radio" id="RENEWAL" name="RENEWAL" value="P" checked="1" styleclass="Transfer_radio_right_date" />								
								<Label styleclass="ACop_LBL_accDetleft"  >
									<mba:message key="Open.Deposit.Renewal.Principal.Only"/>
								</Label>
							</Panel>
					
							<Panel id="DetailsThree"  layout="horizontal" sepspacing="0" styleclass="Transfers_Panel_Components_Radio_In">								
								<Input type="radio" id="RENEWAL" name="RENEWAL"  value="I" checked="1" styleclass="Transfer_radio_right_date" />						
								<Label styleclass="ACop_LBL_accDetleft"  >
									<mba:message key="Open.Deposit.Renewal.Interest.Only"/>
								</Label>
							</Panel>
						</Panel>
					</Panel>

					<Panel id="period" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Open.Deposit.Account.Period"/>
						</Label>

						<Panel id="DetailsOne"  layout="horizontal" sepspacing="24dp" styleclass="Service_Panel_Components_Radio_In">
							<Input id="depositDurationMonths" name="depositDurationMonths" type="number" maxlength="2" placeholder="Months" styleclass="BP_Text_right_ServiceRightSmallLeft" />
							<Input id="depositDurationDays" name="depositDurationDays" type="number" maxlength="3" placeholder="Days" styleclass="BP_Text_right_ServiceRightSmall" />
						</Panel>
					</Panel>

					<Panel id="IntCal" styleclass="Service_Panel_Combo">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Open.Deposit.Account.Interest.Instruction"/>
						</Label>

						<Panel id="InterestOpt"  layout="vertical" sepspacing="0" styleclass="Service_Panel_Components_Radio_Dbl">

							<Panel id="DetailsOne"  layout="horizontal" sepspacing="0" styleclass="Service_Panel_Components_Radio_Inside">

								<Input type="radio" id="InstructType" name="InstructType"  value="CalculateInflow"	checked="1" styleclass="Transfer_radio_right_date" />

								<Label styleclass="ACop_LBL_ServiceDetleft"  >
									<mba:message key="Open.Deposit.Account.Renew"/>
								</Label>

								<Select id="Inflow" name="Inflow" viewmode="picker" styleclass="Service_Dropdown_TransferSmall_IIOne_new">
									<mba:forEach items="${ValueObject5}" var="inflow">
			                			<mba:set var="act"><mbaParams:value key="Inflow"/></mba:set>
			                			<Option value="<mba:out value="${inflow.code}" />"
			                				<mba:if test='${act eq inflow.description}'>
												selected="1"
											</mba:if>	
			    	            		><mba:out value="${inflow.description}"/></Option>
		        	    			</mba:forEach>   
								</Select>
							</Panel>

							<Panel id="DetailsOne"  layout="horizontal"  styleclass="Service_Panel_Components_Radio_Inside">

								<Input type="radio" id="InstructType" name="InstructType"  value="CalculateOutflow" checked="1" styleclass="Transfer_radio_right_date" />

								<Label styleclass="ACop_LBL_ServiceDetleft"  >
									<mba:message key="Open.Deposit.Account.Redeem"/>
								</Label>

								<Select id="Outflow" name="Outflow" viewmode="picker" styleclass="Service_Dropdown_TransferSmall_IITwo_new">
									<mba:forEach items="${ValueObject6}" var="outflow">
										<mba:set var="act1"><mbaParams:value key="Outflow"/></mba:set>
										<Option value="<mba:out value="${outflow.code}" />"
											<mba:if test='${act1 eq outflow.description}'>
												selected="1"
											</mba:if>	
										><mba:out value="${outflow.description}"/></Option>
			        	    		</mba:forEach> 
								</Select>
							</Panel>
					</Panel>
					</Panel>
					

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>

					<c:if test="${empty selectedaccindex}">
						<Input type="text" id="Deposit_Account" name="Deposit_Account" value="<mba:out value="${ValueObject2[0].accountNumber}" object="Deposit_Account"/>" hidden="1" />
						<Input type="text" id="Redeem_Account" name="Redeem_Account" value="<mba:out value="${ValueObject2[0].accountNumber}" object="Redeem_Account"/>" hidden="1" />
					</c:if>
					<c:if test="${not empty selectedaccindex}">
						<Input type="text" id="Deposit_Account" name="Deposit_Account" value="<mba:out value="${ValueObject2[ACCOUNT_IDX].accountNumber}" object="Deposit_Account"/>" hidden="1" />
						<Input type="text" id="Redeem_Account" name="Redeem_Account" value="<mba:out value="${ValueObject2[ACCOUNT_IDX].accountNumber}" object="Redeem_Account"/>" hidden="1" />
					</c:if>

					<Input type="text" id="RequestId" name="RequestId" value="FDR" hidden="1" />

					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button" anchor="AndroidTab_ServiceDepositRenewUrlRq&amp;TYPE=DEP&amp;CLICKED=SRDEPRENEW&amp;menuId=FDRE" bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Service.Request.Button.Reset"/>
						</Button>
						<Button id="Continue" name="Continue" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Service.Request.Button.Continue"/>
						</Button>
					</Panel>

				</Panel>
			</Panel>
		</Panel>
	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>