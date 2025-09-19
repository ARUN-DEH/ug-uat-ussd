<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceLoanApply" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >

    	<%@ include file="AndroidTab_Header.jsp" %>     

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >

        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>            

			<!-- Submenus -->
			<%@ include file="AndroidTab_ServiceSubmenu.jsp" %> 

			<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
				<Panel id="AcService_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >				
					<mba:choose>
						<mba:when test="${CLICKED eq 'SRLOANAPPLY'}">
			         		 <Button id="ServiceAc_BTN_ApplyLoan" styleclass="ButtonPaneLBTN_Style11" type="button" anchor="AndroidTab_ServiceLoanAccountsSelUrlRq">
								<mba:message key="Loan.Accounts.Apply.Car.Loan"/>
							</Button>
			        	 </mba:when>
			         	<mba:otherwise>
							<Button id="ServiceAc_BTN_ApplyLoan" styleclass="ButtonPaneLBTN_Style1" type="button" anchor="AndroidTab_ServiceLoanAccountsSelUrlRq">
								<mba:message key="Loan.Accounts.Apply.Car.Loan"/>
							</Button>
			         	</mba:otherwise>
		           	 </mba:choose>
		           	 <Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSep_Style"/>
				</Panel>

				<Panel id="AcService_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_ServiceHeading">
							<mba:message key="Service.Request.Open.Loan.Account"/>
						</Label>
					</Panel>

					<Panel id="Loan_Amt" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Loan.Accounts.Loan.Amount"/>
						</Label>
						<Input id="USERENTEREDAMOUNT" name="USERENTEREDAMOUNT" type="number" size="10" placeholder="0.00" styleclass="BP_Text_right_ServiceBig" />
					</Panel>

					<Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Open.Account.Currency"/>
						</Label>

						<Select id="USERCHOSENCURRENCY" name="USERCHOSENCURRENCY" placeholder="Select" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
							<mba:forEach items="${ValueObject5}" var="currency">
		                		<mba:set var="curren"><mbaParams:value key="USERCHOSENCURRENCY"/></mba:set>
		                		<Option value="<mba:out value="${currency.description}" />|<mba:out value="${currency.code}" />"
		                			<mba:if test='${curren eq currency.description}'>
										selected="1"
									</mba:if>	
		    	            	><mba:out value="${currency.description}" /></Option>
	        	    		</mba:forEach>    
						</Select>

					</Panel>

					<Panel id="StartDate" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Loan.Accounts.Start.Date"/>
						</Label>

						<Date id="LOAN_START_DATE" name="LOAN_START_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>
					</Panel>


					 
					 <Panel id="Mode" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Loan.Accounts.Disbursement.Mode"/>
						</Label>

						<Panel id="DetailsOne"  layout="horizontal"  styleclass="Service_Panel_Components_Radio_In">

							<Input type="radio" id="DISBURSEMENT_MODE" name="DISBURSEMENT_MODE" value="Credit to Account" checked="1" styleclass="Transfer_radio_right_date" />

							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.Account"/>
							</Label>

							<Input type="radio" id="DISBURSEMENT_MODE" name="DISBURSEMENT_MODE" value="By Cheque" checked="1" styleclass="Service_radio_right_date_PM" />

							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.Cheque"/>
							</Label>

						</Panel>
					</Panel>
					<Panel id="AccNum" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Service.Request.Account.Number"/>
						</Label>
						<Select id="USERCHOSENACCID_LOAN" name="USERCHOSENACCID_LOAN" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
							<mba:forEach items="${ValueObject1}" var="accounts">
		                		<mba:set var="act"><mbaParams:value key="USERCHOSENACCID_LOAN"/></mba:set>
		                		<Option value="<mba:out value="${accounts.accountNumber}" />"
		                			<mba:if test='${act eq accounts.accountNumber}'>
										selected="1"
									</mba:if>	
		    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>
	        	    		</mba:forEach>  
						</Select>

					</Panel>
					

					<Panel id="Purpose" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Loan.Accounts.Purpose"/>
						</Label>
						<Input id="PURPOSE" name="PURPOSE" type="text" size="20"  styleclass="BP_Text_right_ServiceBig" />
					</Panel>

					<Panel id="Rate" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Loan.Accounts.Interest.Rate"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" >
							<mba:out name="INTEREST_RATE_VALUE" object="cache" /> %
						</Label>
					</Panel>

					<Panel id="OpenHeadingSmall" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_ServiceHeadingSmall">
							<mba:message key="Loan.Accounts.Repayment.Options"/>
						</Label>
					</Panel>

					<Panel id="ModePrincipal" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Loan.Accounts.Principal.Payment.Mode"/>
						</Label>

						<Panel id="DetailsOne"  layout="horizontal"  styleclass="Service_Panel_Components_Radio_In">

							<Input type="radio" id="PRINCIPAL_PAY_MODE" name="PRINCIPAL_PAY_MODE"  value="Debit to Account" checked="1" styleclass="Transfer_radio_right_date" />

							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Loan.Accounts.Debit.Account"/>
							</Label>

							<Input type="radio" id="PRINCIPAL_PAY_MODE" name="PRINCIPAL_PAY_MODE"  value="By Cheque" checked="1" styleclass="Service_radio_right_date_PM" />

							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.Cheque"/>
							</Label>

						</Panel>
					</Panel>

					<Panel id="AccNum" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Service.Request.Account.Number"/>
						</Label>

						<Select id="PRIN_PAY_ACC" name="PRIN_PAY_ACC" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
							<mba:forEach items="${ValueObject1}" var="accounts">
		                		<mba:set var="act"><mbaParams:value key="PRIN_PAY_ACC"/></mba:set>
		                		<Option value="<mba:out value="${accounts.accountNumber}" />"
		                			<mba:if test='${act eq accounts.accountNumber}'>
										selected="1"
									</mba:if>	
		    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>
	        	    		</mba:forEach>  
						</Select>

					</Panel>

			 		<Panel id="ModeInterest" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Loan.Accounts.Interest.Payment.Mode"/>
						</Label>

						<Panel id="DetailsOne"  layout="horizontal"  styleclass="Service_Panel_Components_Radio_In">

							<Input type="radio" id="INTEREST_PAY_MODE" name="INTEREST_PAY_MODE"  value="Debit to Account" checked="1" styleclass="Transfer_radio_right_date" />

							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Loan.Accounts.Debit.Account"/>
							</Label>

							<Input type="radio" id="INTEREST_PAY_MODE" name="INTEREST_PAY_MODE"  value="By Cheque" checked="1" styleclass="Service_radio_right_date_PM" />

							<Label styleclass="ACop_LBL_ServiceDetleft"  >
								<mba:message key="Open.Deposit.Account.Cheque"/>
							</Label>
						</Panel>
					</Panel>

					<Panel id="AccNum" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Service.Request.Account.Number"/>
						</Label>

						<Select id="INT_PAY_ACC" name="INT_PAY_ACC" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
							<mba:forEach items="${ValueObject1}" var="accounts">
		                		<mba:set var="act"><mbaParams:value key="INT_PAY_ACC"/></mba:set>
		                		<Option value="<mba:out value="${accounts.accountNumber}" />"
		                			<mba:if test='${act eq accounts.accountNumber}'>
										selected="1"
									</mba:if>	
		    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>
	        	    		</mba:forEach>  
						</Select>

					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>

					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button" anchor="AndroidTab_ServiceLoanAccountsUrlRq&amp;menuId=LAOPN&amp;CLICKED=SRLOANAPPLY" bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Service.Request.Button.Reset"/>
						</Button>
						<Button id="Continue" name="Continue" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Service.Request.Button.Continue"/>
						</Button>
					</Panel>

					<Input type="text" id="INTEREST_RATE_VALUE" name="INTEREST_RATE_VALUE" value="<mba:out name="INTEREST_RATE_VALUE" object="cache"/>" hidden="1" />

				</Panel>
			</Panel>
		</Panel>
	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</Viewcontainer>