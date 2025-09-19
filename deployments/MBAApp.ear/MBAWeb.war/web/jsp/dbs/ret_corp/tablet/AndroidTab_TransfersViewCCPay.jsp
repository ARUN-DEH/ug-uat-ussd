<%@ include file="CommonInclude.jsp" %>


<Viewcontainer  id="AndroidTab_TransfersViewCCPay"  layout="vertical"  bgimagesrc="fb_login_bg.png"  sepspacing="0"  pagetype="update">

	 <!-- Right Panel bottom -->

				<Panel  id="AcTransfer_PNL_Workflow"  layout="vertical"  vscrollable="true"  styleclass="RightMainPaneL_Style">



					<Panel id="help" styleclass="Transfers_Panel_Components_Help">

						<mba:Help/>

					</Panel>



					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_from" styleclass="ACop_LBL_accDetleft"><mba:message key="TransferSingle.FromLabel"/></Label>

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

						<Label id ="AcTransfer_LBL_to" styleclass="ACop_LBL_accDetleft">

							<mba:message key="TransferSingle.ToLabel"/>

						</Label>

						<Label id ="AcTransfer_LBL_value" styleclass="ACop_LBL_accDetRightTransfer" top="17%">				

							<mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO"/>

						</Label>



					</Panel>

					<Panel id="date" styleclass="Transfers_Panel_Components" sepspacing="0">

                      <Label styleclass="ACop_LBL_accDetleft"  >

                                       <mba:message key="TransferView.Date"/> 

                      </Label>                                                  

                   <Panel id="DateSmall" layout="horizontal" styleclass="Transfers_Panel_Components_Radio_View">
						<Date id="TXN_DATE_FROM" name="TXN_DATE_FROM" format="<mba:message key="MBTab_DateFormat"/>"
							styleclass="Transfer_date_right_transfer">
							${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
							</Date>
						<Date id="TXN_DATE_TO" name="TXN_DATE_TO" format="<mba:message key="MBTab_DateFormat"/>" 
							styleclass="Transfer_date_right_View">
							${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
							</Date>
					</Panel>
     			</Panel>

     			

     			 <Panel id="Details" styleclass="Transfers_Panel_Components_Radio_Details">

  						<Label styleclass="ACop_LBL_accDetleftDet"><mba:message key="TransferView.Details"/></Label> 

							 <Panel id="DetailsOptions" layout="vertical" sepspacing="0" left="34%" styleclass="Panel_Components_Radio_Small">

									 <Panel id="DetailsOne" layout="horizontal"  sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">

  											<Input type="radio" id="TX" name="TX" value="single" checked="1" styleclass="Transfer_radio_right_date" /> 

  											<Label styleclass="ACop_LBL_accDetleft"><mba:message key="TransferView.radio.single"/></Label> 

  									  </Panel>

									 <Panel id="DetailsTwo" layout="horizontal"  sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">

  											<Input type="radio" id="TX" name="TX" value="rec" styleclass="Transfer_radio_right_date" /> 

  											<Label styleclass="ACop_LBL_accDetleft"><mba:message key="TransferView.radio.recurring"/></Label> 

  									  </Panel>
  									  <Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
											 <Input type="radio" id="TX" name="TX" value="incomplete" styleclass="Transfer_radio_right_date" /> 
										     <Label styleclass="ACop_LBL_accDetleft"><mba:message key="TransferView.radio.incomplt"/></Label> 
								      </Panel>
									<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
											  <Input type="radio" id="TX" name="TX" value="complete" styleclass="Transfer_radio_right_date" /> 
											  <Label styleclass="ACop_LBL_accDetleft"><mba:message key="TransferView.radio.complt"/></Label> 
									  </Panel>


  							</Panel>

  				</Panel>

     			

     				<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="CancelRq" name="CancelRq" type="button" bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain">

							<mba:message key="TransferSingle.Button.Reset"/>

						</Button>

						<Button id="GoCCRq" name="GoCCRq" type="submit" bgimagesrc="primary_action_blue.png" value="Login" styleclass="Button_rightGrey_TransferMainRight">

							<mba:message key="TransferSingle.Button.Go"/>

						</Button>

					</Panel>

			

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam/>
	
		</Panel>

</Viewcontainer>

