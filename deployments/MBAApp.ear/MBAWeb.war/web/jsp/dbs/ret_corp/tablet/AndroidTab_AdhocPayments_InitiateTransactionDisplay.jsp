<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_AdhocPayments_InitiateTransactionDisplay" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
            	
              	
	 <!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

			
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="AdhocPayment.FromLabel"/></Label>


						<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
							<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">              		
	                		<Option value="<mba:out value="${position.index}"/>"
	                			<mba:if test="${position.index==0}">
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>
	        	    		</mba:forEach>  
						</Select>


					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="AdhocPayment.ToLabel"/>
						</Label> 
						<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out name="ADHOC_BILLER" object="cache"/>
						</Label>

					</Panel>
					
					<mba:forEach items="${BILLERFIELDS}" var="billerFields" varStatus="rowCounter">
						<Panel id="cc" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft"><mba:out value="${billerFields.key}"/></Label>
				 			<Input id="ConsumerCode${rowCounter.index}" name="ConsumerCode${rowCounter.index}" type="<mba:out value="${billerFields.value.tagType}"/>" styleclass="BP_Text_right_TransferSmall" maxlength="<mba:out value="${billerFields.value.tagSize}"/>"/>
				 		</Panel>
					</mba:forEach>

					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="AdhocPayment.AmtLabel"/>
						</Label>

						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" size="16" placeholder="0.00" styleclass="BP_Text_right_TransferSmall" />

					</Panel>
					
					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="AdhocPayment.DateLabel"/>
						</Label>

						<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">							
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>

					</Panel>
					
					
					<Panel id="network" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="AdhocPayment.NetworkLabel"/>
						</Label>

						<Select id="NETWORK_ID" name="NETWORK_ID" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
							 <mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">                
				                <Option value="<mba:out value="${cocd.code}"/>"
				                	<mba:if test="${position.index==0}">
										selected="1"
									</mba:if>	
				    	        ><mba:out value="${cocd.description}"/></Option>
				        	</mba:forEach>   
						</Select>

					</Panel>				
					
								

					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="AdhocPayment.RemarksLabel"/>
						</Label>
						<Input id="REMARKS" name="REMARKS" type="text" size="25" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>





					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button"  value="Login"
						bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_AdhocPaymentsSingleReset" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="AdhocPayment.Button.Reset"/>
						</Button>
						<Button id="ConfirmTransactionRq" name="ConfirmTransactionRq" type="submit" value="Login" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="AdhocPayment.Button.Continue"/>
						</Button>
						
						<Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />
						<Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="ADHOCBILL" hidden="1" />
					</Panel>					
				</Panel>	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
