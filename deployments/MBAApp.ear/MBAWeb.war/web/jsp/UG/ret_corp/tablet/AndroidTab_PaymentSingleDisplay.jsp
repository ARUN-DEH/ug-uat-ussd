<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_PaymentSingleDisplay" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	 <!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="PaymentSingle.FromLabel"/></Label>


						<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
							<mba:forEach items="${ACCOUNTS}" var="accounts" varStatus="position">                		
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
							<mba:message key="PaymentSingle.ToLabel"/>
						</Label> 
						<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out value="${BILLER_LIST_DETAILS[CREDIT_ACCOUNT].billerNickName}"/>
						</Label>

					</Panel>

					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="PaymentSingle.AmtLabel"/>
						</Label>

						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" size="16" placeholder="0.00" styleclass="BP_Text_right_TransferSmall" />

					</Panel>

					<Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="PaymentSingle.CurrLabel"/>
						</Label>

						<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
							 <mba:forEach items="${TxnCurr}" var="cocd" >                
				                <Option value="<mba:out value="${cocd.code}"/>"
				                	<mba:if test="${cocd.defaultValue==true}">
										selected="1"
									</mba:if>	
				    	        ><mba:out value="${cocd.code}"/></Option>
				        	</mba:forEach>   
						</Select>

					</Panel>


					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="PaymentSingle.DateLabel"/>
						</Label>

						<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">							
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>

					</Panel>

					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="PaymentSingle.RemarksLabel"/>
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
							anchor="AndroidTab_PaymentSingleUrlRq" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="PaymentSingle.Button.Reset"/>
						</Button>
						<Button id="SinglePmtRq" name="SinglePmtRq" type="submit" value="Login" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="PaymentSingle.Button.Continue"/>
						</Button>
					</Panel>
					
					<Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />
					<Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="SCHOPAY" hidden="1" />
					
				</Panel>

	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
