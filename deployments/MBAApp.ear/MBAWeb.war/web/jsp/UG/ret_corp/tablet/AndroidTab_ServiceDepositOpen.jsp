<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceDepositOpen" layout="vertical" bgimagesrc="fb_login_bg.png">

	<c:set var="selectedaccindex"  value="${requestScope['UI_CACHE_MANAGER'].cache['ACCOUNT_IDXDEP']}" />

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >

		<%@ include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >

			<!-- Quick Links -->

			<%@ include file="AndroidTab_QuickLinks.jsp" %>

			<!-- Submenus -->

			<%@ include file="AndroidTab_ServiceSubmenu.jsp" %>
                           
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

				<!-- Right Panel bottom -->

				<Panel id="AcService_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_ServiceHeading">
							<mba:message key="Open.Fixed.Deposit.Account"/>
						</Label>
					</Panel>

					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Open.Deposit.Account.Deposit.Amount"/>
						</Label>
						<Input id="AMOUNT" name="AMOUNT" type="number" maxlength="10" placeholder="0.00" styleclass="BP_Text_right_Transfer" />
					</Panel>
					
					<Panel id="period" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Open.Deposit.Account.Period"/>
						</Label>

					
					
					<Panel id="DetailsOne"  layout="horizontal" sepspacing="0dp" styleclass="Service_Panel_Components_Radio_In">

							<Input id="depositDurationMonths" name="depositDurationMonths" type="number" maxlength="2" placeholder="Months" styleclass="BP_Text_right_ServiceRightSmallLeft" />

							<Input id="depositDurationDays" name="depositDurationDays" type="number" maxlength="3" placeholder="Days" styleclass="BP_Text_right_ServiceRightSmallLeft" />

						</Panel>

					</Panel>
					

					<Panel id="Acc_number" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Service.Request.Account.Number"/>
						</Label>
							
						<Select id="Debit_Account" name="Debit_Account" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
							<mba:forEach items="${ValueObject1}" var="accounts">
		                		<mba:set var="act"><mbaParams:value key="Debit_Account"/></mba:set>
		                		<Option value="<mba:out value="${accounts.accountNumber}" />"
		                			<mba:if test='${act eq accounts.accountNumber}'>
										selected="1"
									</mba:if>
		    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>
	        	    		</mba:forEach>  
						</Select>					
							
							  
					</Panel>

					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Open.Deposit.Account.Date"/>
						</Label>

						<Date id="DATE" name="DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_Text_right_Transfer">
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>
					</Panel>

					<Panel id="Id_number" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Open.Deposit.Account.Identification.Number"/>
						</Label>
						<Input id="IDNO" name="IDNO" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>

					<Panel id="Branch" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							 <mba:message key="Open.Deposit.Account.Branch"/>
						</Label>

						<Select id="BRANCH" name="BRANCH" viewmode="picker"  styleclass="Transfers_Dropdown_ServiceBig">
							<mba:forEach items="${ValueObject7}" var="branch" varStatus="position">
		                		<mba:set var="br"><mbaParams:value key="BRANCH"/></mba:set>
		                		<Option value="<mba:out value="${position.index}" />"
		                			<mba:if test='${br eq branch.branchName}'>
										selected="1"
									</mba:if>	
		    	            	><mba:out value="${branch.branchName}"/></Option>
	        	    		</mba:forEach>   
						</Select>

					</Panel>
					
					
					
			

					 <Panel id="TaxOp" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							 <mba:message key="Open.Deposit.Account.Tax.Operative"/>
						</Label>

						<Panel id="DetailsOne"  layout="horizontal"  styleclass="Service_Panel_Components_Radio_In">
							<Input type="radio" id="TaxOperative" name="TaxOperative"  value="Yes" checked="0" styleclass="Transfer_radio_right_date" />
							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.Yes"/>
							</Label>
							<Input type="radio" id="TaxOperative" name="TaxOperative"  value="No" checked="1" styleclass="Service_radio_right_date_PM" />
				
							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.No"/>
							</Label>
						</Panel>

					</Panel>

					<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_ServiceHeading">
							<mba:message key="Open.Deposit.Account.Renew.Redeem.Instructions"/>
						</Label>
					</Panel>

			 		<Panel id="TransferTo" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							 <mba:message key="Open.Deposit.Account.Transfer.proceeds.to"/>
						</Label>

						<Panel id="DetailsOne"  layout="horizontal" styleclass="Service_Panel_Components_Radio_In">
							<Input type="radio" id="TRANSFERTYPE" name="TRANSFERTYPE"  value="MyAcc" checked="1" styleclass="Transfer_radio_right_date" />
							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.Account"/>
							</Label>
							<Input type="radio" id="TRANSFERTYPE" name="TRANSFERTYPE"  value="Cheque" checked="0" styleclass="Service_radio_right_date_PM" />
							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.Cheque"/>
							</Label>
						</Panel>
					</Panel>

					 <Panel id="Maturity" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Open.Deposit.Account.Principal.Maturity"/>
						</Label>

						<Panel id="DetailsOne"  layout="horizontal"  styleclass="Service_Panel_Components_Radio_In">
							<Input type="radio" id="PrincipalMaturity" name="PrincipalMaturity"  value="Renew" checked="1" styleclass="Transfer_radio_right_date" />
							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.Renew"/>
							</Label>
							<Input type="radio" id="PrincipalMaturity" name="PrincipalMaturity"  value="Redeem" checked="0" styleclass="Service_radio_right_date_PM" />
							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.Redeem"/>
							</Label>
						</Panel>
					</Panel>

					<Panel id="IntCal" styleclass="Service_Panel_Combo">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Open.Deposit.Account.Interest.Instruction"/>
						</Label>

						<Panel id="InterestOpt"  layout="vertical" sepspacing="0" styleclass="Service_Panel_Components_Radio_Dbl">

							<Panel id="DetailsOne"  layout="horizontal" styleclass="Service_Panel_Components_Radio_Inside">

								<Input type="radio" id="InstructType" name="InstructType"  value="RenInt" checked="1" styleclass="Transfer_radio_right_date" />
								<Label styleclass="ACop_LBL_ServiceDetleft"  >
									<mba:message key="Open.Deposit.Account.Renew"/>
								</Label>
						
								<Select id="Inflow" name="Inflow" viewmode="picker" styleclass="Service_Dropdown_Deposit1">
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
								<Input type="radio" id="InstructType" name="InstructType"  value="RedInt" checked="0" styleclass="Transfer_radio_right_date" />
								<Label styleclass="ACop_LBL_ServiceDetleft"  >
									<mba:message key="Open.Deposit.Account.Redeem"/>
								</Label>
						
								<Select id="Outflow" name="Outflow" viewmode="picker" styleclass="Service_Dropdown_Deposit2">
									<mba:forEach items="${ValueObject5}" var="outflow">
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

					

					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button" anchor="AndroidTab_ServiceDepositOpenUrlRq&amp;TYPE=DEP&amp;menuId=FDOPEN&amp;CLICKED=SRDEPACC" bgimagesrc="secondary_action_grey.png" value="Reset" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Service.Request.Button.Reset"/>
						</Button>
						<Button id="Continue" name="Continue" type="submit" value="Continue" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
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
