<%@ include file="CommonInclude.jsp" %>



	<Viewcontainer id="AndroidTab_EditSingleCC" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

	 <!-- Right Panel bottom -->

				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

						<Panel id="help" styleclass="Transfers_Panel_Components_Help">

						<mba:Help/>

						</Panel>
						
						
						<mba:set var="transfer" value="${SELECTED_SCH_TRANSFER}"></mba:set>
						<mba:set var="frmAct" value="${FROM_ACT}"/>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_from" styleclass="ACop_LBL_accDetleft"><mba:message key="TransferSingle.FromLabel"/></Label>

						<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">

							<mba:forEach items="${ACCOUNTS}" var="accounts" varStatus="position">                		

	                		<Option value="<mba:out value="${position.index}"/>"

	                			<mba:if test="${accounts.accountNumber eq frmAct.accountNumber}">

									selected="1"

								</mba:if>	

	    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>

	        	    		</mba:forEach>  

						</Select>

					</Panel>
					
						<mba:set var="toAct" value="${TO_ACT}"/>

					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_to" styleclass="ACop_LBL_accDetleft">

							<mba:message key="TransferSingle.ToLabel"/>

						</Label>

						


						<Select id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">

							<mba:forEach items="${ValueObject4}" var="ccAccounts" varStatus="position">                		

	                		<Option value="<mba:out value="${position.index}"/>"

	                			<mba:if test="${ccAccounts.cardNo eq toAct.cardNo}">

									selected="1"

								</mba:if>	

	    	            	><mba:out value="${ccAccounts.cardNo}" entity="CREDITCARDNO"/></Option>

	        	    		</mba:forEach>  

						</Select>

					



					</Panel>



					<Panel id="amount" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_amt" styleclass="ACop_LBL_accDetleft">

							<mba:message key="TransferSingle.AmtLabel"/>

						</Label>



						<Input id="ENTRY_AMT" name="ENTRY_AMT" size="16" type="number" styleclass="BP_Text_right_TransferSmall" value="${transfer.totalAmount}" />



					</Panel>



					<Panel id="currency" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_cur" styleclass="ACop_LBL_accDetleft">

							<mba:message key="TransferSingle.CurrLabel"/>

						</Label>


						<mba:set var="currency" value="${transfer.transactionCurrency}"></mba:set>
						<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">

							 <mba:forEach items="${CRN}" var="cocd" >                

				                <Option value="<mba:out value="${cocd.code}"/>"

				                	<mba:if test="${cocd.code eq currency}">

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
									<mba:out value="${TXNDATE}"/>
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

						<Button id="resetSingleCCRq" name="resetSingleCCRq" type="submit" bgimagesrc="secondary_action_grey.png" value="Login" 	styleclass="Button_rightGrey_TransferMain">

							<mba:message key="TransferSingle.Button.Reset"/>

						</Button>

						<Button id="EditSingleCCRq" name="EditSingleCCRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png"							

							   styleclass="Button_rightGrey_TransferMainRight"> 

							<mba:message key="TransferSingle.Button.Continue"/>

						</Button>

					</Panel>
					
					<Input type="text" id="position" name="position" value="<mba:out name="position" object="cache"/>" hidden="1" />
			

				
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam/>

	

	</Panel>



</Viewcontainer>		