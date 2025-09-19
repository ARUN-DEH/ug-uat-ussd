<%@ include file="CommonInclude.jsp" %>

	<Viewcontainer id="AndroidTab_EditRecTf" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

	 <!-- Right Panel bottom -->

				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">

						<mba:Help/>

					</Panel>
					
					<mba:set var="frmAct" value="${ValueObject3}"/>
					<mba:set var="transfer" value="${ValueObject4}"></mba:set>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_from" styleclass="ACop_LBL_accDetleft"><mba:message key="TransferSingle.FromLabel"/></Label>

						<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">

							<mba:forEach items="${ACCOUNTS}" var="accounts" varStatus="position">                		

	                		<Option value="<mba:out value="${position.index}"/>"

	                			<mba:if test="${frmAct.accountNumber eq accounts.accountNumber}">

									selected="1"

								</mba:if>	

	    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>

	        	    		</mba:forEach>  

						</Select>

					</Panel>
					
					<mba:set var="toAct" value="${ValueObject9}"/>
					<mba:set var="txnType" value="${ValueObject10}"></mba:set>	
					<mba:set var="dummyVal" value="XFR_TRANSFER"></mba:set>

					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_to" styleclass="ACop_LBL_accDetleft">

							<mba:message key="TransferSingle.ToLabel"/>

						</Label>

										
						<mba:choose>
					<mba:when test="${txnType eq dummyVal}">
						<Select id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">

							<mba:forEach items="${ACCOUNTS}" var="accounts" varStatus="position">                		

	                		<Option value="<mba:out value="${position.index}"/>"

	                			<mba:if test="${toAct.accountNumber eq accounts.accountNumber}">

									selected="1"

								</mba:if>	

	    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>

	        	    		</mba:forEach>  

						</Select>
						</mba:when>
						<mba:otherwise>
						<Select id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
							<mba:forEach items="${benefVoList}" var="benf" varStatus="position">           	
              					<Option value="<mba:out value="${position.index}"/>"
	                			<mba:if test="${toAct.beneficiaryNickName eq benf.beneficiaryNickName}">
									selected="1"
								</mba:if>
							><mba:out value="${benf.beneficiaryNickName}" entity="ACCOUNTID"/></Option>
	        	    		</mba:forEach> 
						</Select>
						</mba:otherwise>
						</mba:choose>

						

					</Panel>

					<Panel id="amount" styleclass="Transfers_Panel_Components">						    
			
				   		<Label id="AcTransfer_LBL_amt" styleclass="ACop_LBL_accDetleft">
			
							<mba:message key="TransferRecurring.AmtLabel"/>
			
						</Label>
			
						<Input id="ENTRY_AMT" name="ENTRY_AMT" size="16" type="number"  styleclass="BP_Text_right_TransferSmall" value="${transfer.totalAmount}"/>
			
				</Panel>
			
				<Panel id="currency" styleclass="Transfers_Panel_Components">	

					<Label id="AcTransfer_LBL_currency" styleclass="ACop_LBL_accDetleft" >
		
						<mba:message key="TransferRecurring.CurrLabel"/>
		
					</Label>
					<mba:set var="currency" value="${transfer.transactionCurrency}"></mba:set>
					<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
		
						 <mba:forEach items="${TXNCRN}" var="cocd" >                
		
			                <Option value="<mba:out value="${cocd.code}"/>"
		
			                	<mba:if test="${cocd.code eq currency}">
		
									selected="1"
		
								</mba:if>	
		
			    	        ><mba:out value="${cocd.code}"/></Option>
		
			        	</mba:forEach>   
		
					</Select>
		
					</Panel>

					<Panel id="freq" styleclass="Transfers_Panel_Components">	
		
					<Label id="AcTransfer_LBL_frequency" styleclass="ACop_LBL_accDetleft" >
		
						<mba:message key="TransferRecurring.FreqLabel"/>
		
					</Label>
		
					
					<mba:set var="freq" value="${transfer.recurringFrequency}"></mba:set>
					<Select id="REC_FREQ" name="REC_FREQ" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
						<mba:forEach items="${RECFREQ}" var="cocd">                		
	                		<Option value="<mba:out value="${cocd.code}" />"
	                		<mba:choose>
										<mba:when test="${cocd.description eq freq}">
	                				selected="1"
	                			</mba:when>
	                		</mba:choose>
	                	><mba:out value="${cocd.description}" /></Option>
	        			</mba:forEach>  
					</Select>
		
					</Panel>
		
		<mba:set var="frequency" value="Every N Days"></mba:set>
		
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_NoOfdays" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.DaysLabel"/>
			</Label>
			<mba:choose>
			<mba:when test="${transfer.recurringFrequency eq frequency}">
					<Input id="REC_NDAYS" name="REC_NDAYS" type="number" value="${transfer.noOfDays}" size="5" styleclass="BP_Text_right_TransferSmall" />
				</mba:when>
				<mba:otherwise>
					<Input id="REC_NDAYS" name="REC_NDAYS" type="number"  size="5" styleclass="BP_Text_right_TransferSmall" />
				</mba:otherwise>
				</mba:choose>	
		</Panel>
		
		
		
		
				<Panel id="date" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_date" styleclass="ACop_LBL_accDetleft">

							<mba:message key="TransferSingle.DateLabel"/>

						</Label>

						<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">							
							<mba:out value="${TXNDATE}"/>
						</Date>
					</Panel>
					
		
				<Panel id="date" styleclass="Transfers_Panel_Components">
					<Label id="AcTransfer_LBL_Installment" styleclass="ACop_LBL_accDetleft">
						<mba:message key="TransferRecurring.InstLabel"/>
					</Label>
					
					
					<Input id="REC_INSTLMNT" name="REC_INSTLMNT" type="number"  size="5"  styleclass="BP_Text_right_TransferSmall" value="${transfer.noOfInstallments}"/>
					
				</Panel>
				
				
				
				<Panel id="holidays"   styleclass="Transfers_Panel_Components_Radio">
					<Label id="AcTransfer_LBL_Holidays" styleclass="ACop_LBL_accDetleft" >
						<mba:message key="TransferRecurring.HolidayLabel"/>
					</Label>
			
						<Panel id="holidayOptions"  layout="vertical"  sepspacing="0" left="15%" styleclass="Transfers_Panel_Components_Radio_Small" >
			
						<mba:set var="holCrit" value="${ValueObject8}"></mba:set>
			       			<mba:forEach items="${HOLIDAY}" var="cocd" varStatus="position" >
								<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
						
									<Input type="radio" id="HOL_CRIT" name="HOL_CRIT" value="<mba:out value="${cocd.code}"/>" styleclass="Transfer_radio_right_date"
									<mba:choose>
		                                <mba:when test="${cocd.code eq holCrit}">
										checked="1" 							
										</mba:when>									
									</mba:choose>	
									/>
									<Label id="AcTransfer_LBL_HolidaysValue" styleclass="ACop_LBL_accDetleft" >
												<mba:out value="${cocd.description}"/>
									</Label>
								</Panel>
							</mba:forEach>
					</Panel>
</Panel>		
		
					<Panel id="date" styleclass="Transfers_Panel_Components">		
			<Label id="AcTransfer_LBL_remarks" styleclass="ACop_LBL_accDetleft" >
				<mba:message key="TransferRecurring.RemarksLabel"/>
			</Label>
			
			<Input id="REMARKS" name="REMARKS" type="text"  size="25" styleclass="BP_Text_right_Transfer"/>
	   </Panel>
	     	<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="AcTransfer_IMG_line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>
		
			     	
				<Panel id="buttons" styleclass="Transfers_Panel_Components"	sepspacing="0" layout="horizontal" >

						<Button id="resetRecTransferRq" name="resetRecTransferRq" type="button" bgimagesrc="secondary_action_grey.png" value="Login"

							styleclass="Button_rightGrey_TransferMain">

							<mba:message key="TransferSingle.Button.Reset"/>

						</Button>

						<Button id="EditRecTransferRq" name="EditRecTransferRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png"							

							 styleclass="Button_rightGrey_TransferMainRight">

							<mba:message key="TransferSingle.Button.Continue"/>

						</Button>

					</Panel>

			<Input type="text" id="position" name="position" value="<mba:out name="position" object="cache"/>" hidden="1" />

		</Panel>
						
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam/>



</Viewcontainer>	

