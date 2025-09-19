<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceDepositSelRenew" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<c:set var="selectedaccindex"  value="${requestScope['UI_CACHE_MANAGER'].cache['ACCOUNT_IDX']}" />

			<!-- Right Panel Top -->                           
			<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				<Panel id="AcService_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >

					<!-- Tab - 1 (Deposit Account Open) -->
		             <mba:choose>
						<mba:when test="${CLICKED eq 'SRDEPACC'}">		
							<Button id="ServiceAc_BTN_openAcc" name="ServiceAc_BTN_openAcc" anchor="AndroidTab_ServiceDepositOpenUrlRq&amp;TYPE=DEP&amp;CLICKED=SRDEPACC&amp;menuId=FDOPEN" styleclass="ButtonPaneLBTN_Style1" type="button">
								<mba:message key="Service.Request.Open.Account"/>
							</Button>
				        </mba:when>		               
				        <mba:otherwise>
							<Button id="ServiceAc_BTN_openAcc" name="ServiceAc_BTN_openAcc" anchor="AndroidTab_ServiceDepositOpenUrlRq&amp;TYPE=DEP&amp;CLICKED=SRDEPACC&amp;menuId=FDOPEN" styleclass="ButtonPaneLBTN_Style1" type="button">
								<mba:message key="Service.Request.Open.Account"/>
							</Button>
				        </mba:otherwise>
				         <Line styleclass="ACop_LINE_line"/>
				   	</mba:choose>					

					<!-- Tab - 2 (Accounts Renewal) -->
		             <mba:choose>
						<mba:when test="${CLICKED eq 'SRDEPRENEW'}">		
							<Button id="ServiceAc_BTN_AccRen" name="ServiceAc_BTN_AccRen" styleclass="ButtonPaneLBTN_Style21" type="button" anchor="AndroidTab_ServiceDepositRenewUrlRq&amp;TYPE=DEP&amp;CLICKED=SRDEPRENEW&amp;menuId=FDRE">
								<mba:message key="Service.Request.Account.Renewal"/>
							</Button>
				        </mba:when>		               
				        <mba:otherwise>
							<Button id="ServiceAc_BTN_AccRen" name="ServiceAc_BTN_AccRen" styleclass="ButtonPaneLBTN_Style2" type="button" anchor="AndroidTab_ServiceDepositRenewUrlRq&amp;TYPE=DEP&amp;CLICKED=SRDEPRENEW&amp;menuId=FDRE">
								<mba:message key="Service.Request.Account.Renewal"/>
							</Button>
				        </mba:otherwise>
				         <Line styleclass="ACop_LINE_line"/>
				   	</mba:choose>					

					<!-- Tab - 3 (Break Account) -->
		             <mba:choose>
						<mba:when test="${CLICKED eq 'SRDEPBREAK'}">		
							<Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="ButtonPaneLBTN_Style31" type="button" anchor="AndroidTab_ServiceDepositBreakUrlRq&amp;TYPE=DEP&amp;menuId=FDB&amp;CLICKED=SRDEPBREAK">
								<mba:message key="Service.Request.Break.Account"/>
							</Button>
				        </mba:when>		               
				        <mba:otherwise>
							<Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="ButtonPaneLBTN_Style3" type="button" anchor="AndroidTab_ServiceDepositBreakUrlRq&amp;TYPE=DEP&amp;menuId=FDB&amp;CLICKED=SRDEPBREAK">
								<mba:message key="Service.Request.Break.Account"/>
							</Button>
				        </mba:otherwise>
				         <Line styleclass="ACop_LINE_line"/>
				   	</mba:choose>
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSep_Style"/>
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
							    <mba:out value="${ValueObject2[ACCOUNT_IDX].accountNumber}" entity="ACCOUNTID" />							
						</Label>
					</Panel>

					<Panel id="OpenHeadingSmall" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_ServiceHeadingSmall">
							<mba:message key="Open.Deposit.Renewal.Instruction"/>
						</Label>
					</Panel>

					<Panel id="OpenHeadingSmall" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftDet" >
							<mba:message key="Open.Deposit.Renewal.Type"/>
						</Label>
					</Panel>

					<Panel id="Details"   styleclass="Service_Panel_Components_Radio_Details">

						<Panel id="DetailsOptions"  layout="vertical" sepspacing="0" styleclass="Transfers_Panel_Components_Radio_Details_Opt" >
				
							<Panel id="DetailsOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
								<Input type="radio" id="RENEWAL" name="RENEWAL"  value="A" checked="1" styleclass="Transfer_radio_right_date" />
								
								<Label styleclass="ACop_LBL_accDetleft"  >
									<mba:message key="Open.Deposit.Renewal.Interest.Principal"/>
								</Label>
							</Panel>

							<Panel id="DetailsTwo"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
								<Input type="radio" id="RENEWAL" name="RENEWAL" value="P" checked="1" styleclass="Transfer_radio_right_date" />
								
								<Label styleclass="ACop_LBL_accDetleft"  >
									<mba:message key="Open.Deposit.Renewal.Principal.Only"/>
								</Label>
							</Panel>
					
							<Panel id="DetailsThree"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
								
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

						<Panel id="DetailsOne"  layout="horizontal" styleclass="Service_Panel_Components_Radio_In">
							<Input id="depositDurationMonths" name="depositDurationMonths" type="number" maxlength="2" placeholder="Months" styleclass="BP_Text_right_TransferSmall" />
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

							<Panel id="DetailsOne"  layout="horizontal" sepspacing="0" styleclass="Service_Panel_Components_Radio_Inside">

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
						<Button id="Reset" name="Reset" type="submit" bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Service.Request.Button.Reset"/>
						</Button>
						<Button id="Continue" name="Continue" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Service.Request.Button.Continue"/>
						</Button>
					</Panel>
				</Panel>
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceDepositSelRenew" hidden="1" />
			<mba:mbparam/>
		</Panel>
		
</Viewcontainer>