<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_TransfersSingleDisplay" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	 <!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_from" styleclass="ACop_LBL_accDetleft"><mba:message key="TransferSingle.FromLabel"/></Label>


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

						<Label id ="AcTransfer_LBL_to" styleclass="ACop_LBL_accDetleft">
							<mba:message key="TransferSingle.ToLabel"/>
						</Label>
						<Label id ="AcTransfer_LBL_value" styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNickName}"/>-<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID"/>-Self
						</Label>

					</Panel>

					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label id ="AcTransfer_LBL_amt" styleclass="ACop_LBL_accDetleft">
							<mba:message key="TransferSingle.AmtLabel"/>
						</Label>

						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" size="16" placeholder="0.00" styleclass="BP_Text_right_TransferSmall" />

					</Panel>

					<Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label id ="AcTransfer_LBL_cur" styleclass="ACop_LBL_accDetleft">
							<mba:message key="TransferSingle.CurrLabel"/>
						</Label>

						<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
							 <mba:forEach items="${TXNCRN}" var="cocd" >                
				                <Option value="<mba:out value="${cocd.code}"/>"
				                	<mba:if test="${cocd.defaultValue==true}">
										selected="1"
									</mba:if>	
				    	        ><mba:out value="${cocd.code}"/></Option>
				        	</mba:forEach>   
						</Select>

					</Panel>


					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label id ="AcTransfer_LBL_date" styleclass="ACop_LBL_accDetleft">
							<mba:message key="TransferSingle.DateLabel"/>
						</Label>

						<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">							
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>

					</Panel>

					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label id ="AcTransfer_LBL_remarks" styleclass="ACop_LBL_accDetleft">
							<mba:message key="TransferSingle.RemarksLabel"/>
						</Label>
						<Input id="REMARKS" name="REMARKS" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id ="AcTransfer_IMG_line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>


					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="reset" name="reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login"
							anchor="AndroidTab_TransfersSingleUrlRq" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="TransferSingle.Button.Reset"/>
						</Button>
						<Button id="TransferRq" name="TransferRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="TransferSingle.Button.Continue"/>
						</Button>
					</Panel>
					
					<Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />
					<Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="SCHSLF" hidden="1" />

				</Panel>

	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
