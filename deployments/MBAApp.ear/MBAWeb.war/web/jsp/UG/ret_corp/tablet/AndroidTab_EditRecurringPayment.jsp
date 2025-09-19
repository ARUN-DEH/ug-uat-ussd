<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_EditRecurringPayment" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

      
		
				<!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>
					
					<mba:set var="payment" value="${ValueObject4}"></mba:set>
					<mba:set var="selectedAccount" value="${ValueObject3}"></mba:set>
					<mba:set var="selectedBiller" value="${ValueObject9}"></mba:set>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="ViewRecPmtEdit.Fromlabel" /></Label>


						<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
						<mba:forEach items="${ACCOUNTS}" var="account" varStatus="position">
							<Option value="${position.index}"
							<mba:choose>
								<mba:when test="${selectedAccount.accountNumber eq account.accountNumber}">
							selected="1"
							</mba:when>
							</mba:choose>
							
							><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Option>							
							</mba:forEach>
						</Select>


					</Panel>
					
					
					
					
						<Panel id="to" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ViewRecPmtEdit.Tolabel" />
							</Label>
						<Select id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
							<mba:forEach items="${BILLER_LIST_DETAILS}" var="biller" varStatus="position" >
								<Option value="${position.index}"
								<mba:choose>
								<mba:when test="${selectedBiller.billerNickName eq biller.billerNickName}">
								selected="1"
								</mba:when>
								</mba:choose>
								
								><mba:out value="${biller.billerNickName}"/></Option>							
								</mba:forEach>
							</Select>
	
	
						</Panel>
					
					
					<Panel id="amt" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ViewRecPmtEdit.Amtlabel" />
						</Label>
					<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" size="16" value="<mba:out value="${payment.totalAmount}"/>" styleclass="BP_Text_right_Transfer" />


					</Panel>
					
					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ViewRecPmtEdit.Currlabel" />
						</Label>
						<mba:set var="currency" value="${payment.transactionCurrency}"></mba:set>
						<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
						<mba:forEach items="${ValueObject5}" var="cocd">
							<Option value="<mba:out value="${cocd.code}" />" 
							<mba:choose>
								<mba:when test="${cocd.code eq currency}">
							selected="1"
							</mba:when>
							</mba:choose>
							
							><mba:out value="${cocd.description}" /></Option>
							</mba:forEach>
						</Select>
					</Panel>
			
	

			
					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ViewRecPmtEdit.Datelabel" />
						</Label>

						<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">
									<mba:out value="${TXNDATE}"/>			
						</Date>

					</Panel>
					
					<Panel id="freq" styleclass="Transfers_Panel_Components">	
							<Label styleclass="ACop_LBL_accDetleft">
								<mba:message key="ViewRecPmtEdit.FreqLabel"/>
							</Label>
							<mba:set var="frequency" value="${payment.recurringFrequency}"></mba:set>
							<Select id="REC_FREQ" name="REC_FREQ" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
								<mba:forEach items="${ValueObject6}" var="cocd">                		
					                		<Option value="<mba:out value="${cocd.code}" />"
					                		<mba:choose>
				<mba:when test="${cocd.description eq frequency}">
							selected="1"
							</mba:when>
				</mba:choose>
					    	            	><mba:out value="${cocd.description}" /></Option>
					        	</mba:forEach>  
							</Select>
							</Panel>
							
						<Panel id="inst" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ViewRecPmtEdit.InstLabel"/>
							</Label>
						
						
							<Input id="REC_INSTLMNT" name="REC_INSTLMNT" type="number" size="5" value="<mba:out value="${payment.noOfInstallments}"/>" styleclass="BP_Text_right_Transfer" />
						</Panel>
					
							<Panel id="freq" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft">
								<mba:message key="ViewRecPmtEdit.DaysLabel"/>
							</Label>
							<mba:set var="frequency" value="Every N Days"></mba:set>
					
							<mba:choose>
								<mba:when test="${payment.recurringFrequency eq frequency}">
									<Input id="REC_NDAYS" name="REC_NDAYS" type="number" value="<mba:out value="${payment.noOfDays}"/>" size="5" styleclass="BP_Text_right_TransferSmall" />
								</mba:when>
								<mba:otherwise>
									<Input id="REC_NDAYS" name="REC_NDAYS" type="number" size="5" styleclass="BP_Text_right_TransferSmall" />
								</mba:otherwise>	
						</mba:choose>
						</Panel>
						
							
			       							
					
		<Panel id="holidays"   styleclass="Transfers_Panel_Components_Radio">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewRecPmtEdit.HolidaysLabel"/>
			</Label>
			
			<Panel id="holidayOptions"  layout="vertical"  sepspacing="0" left="15%" styleclass="Transfers_Panel_Components_Radio_Small" >
			
			<mba:set var="holCrit" value="${ValueObject8}"></mba:set>
			
			<mba:forEach items="${ValueObject7}" var="cocd" varStatus="position" >
			<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
				<Input type="radio" id="HOL_CRIT" name="HOL_CRIT"
				 styleclass="Transfer_radio_right_date"  value="<mba:out value="${cocd.code}"/>"
					<mba:choose>
						<mba:when test="${cocd.code eq holCrit}">
							checked="1" 							
						</mba:when>									
					</mba:choose>	
					/>
				<Label styleclass="ACop_LBL_accDetleft"  >
					<mba:out value="${cocd.description}"/>
				</Label>
				
				</Panel>
				</mba:forEach>
			</Panel>
			</Panel>
					
						
						
					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ViewRecPmtEdit.Remarkslabel" />
						</Label>
						<Input id="REMARKS" type="text" name="REMARKS" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>


					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="EditViewRecYes" type="submit" name="EditViewRecYes" value="Login"					 
							styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							<mba:message key="ViewRecPmtEdit.Button.Reset" />
						</Button>
						<Button id="ButtonConfirmRec" type="submit" value="ButtonConfirm"							
							 styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
							<mba:message key="ViewRecPmtEdit.Button.Confirm" />
						</Button>
					</Panel>
					
					<Input type="text" id="position" name="position" value="<mba:out name="position" object="cache"/>" hidden="1" />

				</Panel>
			

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
	

</Viewcontainer>
