<%@ include file="CommonInclude.jsp" %>


<Viewcontainer  id="AndroidTab_TransfersViewDisplay"  layout="vertical"  bgimagesrc="fb_login_bg.png"  sepspacing="0"  pagetype="update">

	 <!-- Right Panel bottom -->

				<Panel  id="AcTransfer_PNL_Workflow"  layout="vertical"  vscrollable="true"  styleclass="RightMainPaneL_Style">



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

						
						
						<mba:choose>
						<mba:when test="${DUMMY_TXN_TYPE eq 'XFR_TRANSFER'}">
						<Label id ="AcTransfer_LBL_value" styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNickName}"/>-<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID"/>-Self
						</Label>
						</mba:when>
						<mba:otherwise>
						<Label id ="AcTransfer_LBL_value" styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${benefVoList[CREDIT_ACCOUNT].beneficiaryNickName}"/>-<mba:out value="${benefVoList[CREDIT_ACCOUNT].beneficiaryAccountNumber}" entity="ACCOUNTID"/>-Beneficiary
						</Label>
						</mba:otherwise>
						</mba:choose>



					</Panel>

					<Panel id="date" styleclass="Transfers_Panel_Components" sepspacing="0">
                      <Label styleclass="ACop_LBL_accDetleft"  >
                                      <mba:message key="TransferView.Date"/> 
                      </Label>    
                      <Panel id="DateSmall" layout="horizontal"
				styleclass="Transfers_Panel_Components_Radio_View">                                              
                    <Date id="TXN_DATE_FROM" name="TXN_DATE_FROM" format="<mba:message key="MBTab_DateFormat"/>" styleclass="Transfer_date_right_transfer">
                    ${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
                     </Date>
					<Date id="TXN_DATE_TO" name="TXN_DATE_TO" format="<mba:message key="MBTab_DateFormat"/>" styleclass="Transfer_date_right_View">
					${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
					 </Date>
     			</Panel>
     			</Panel>
     			
     			 <Panel id="Details" styleclass="Transfers_Panel_Components_Radio_Details">
  						<Label styleclass="ACop_LBL_accDetleftDet"><mba:message key="TransferView.Details"/> </Label> 
							<Panel id="holidayOptions"  layout="vertical"  sepspacing="0" left="34%" styleclass="Panel_Components_Radio_Small" >
									 <Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
  											<Input type="radio" id="TX" name="TX" value="single" checked="1" styleclass="Transfer_radio_right_date" /> 
  											<Label styleclass="ACop_LBL_accDetleft"><mba:message key="TransferView.radio.single"/> </Label> 
  									  </Panel>
									 <Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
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

     			<Panel id="line" styleclass="Transfers_Panel_Components">
				<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style"/>
				</Panel>

     				<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="CancelRq" name="CancelRq" type="button" anchor="AndroidTab_TransfersView&amp;menuId=VSCHFT&amp;TXN_TYPE=XFR&amp;TabValue=TXNVIEW"  bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="TransferSingle.Button.Reset"/>
						</Button>
						<mba:choose>
						<mba:when test="${DUMMY_TXN_TYPE eq 'XFR_TRANSFER'}">
						<Button id="GoRq" name="GoRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="TransferSingle.Button.Go"/>
						</Button>
						</mba:when>
						<mba:otherwise>
						<Button id="GoBenfRq" name="GoBenfRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="TransferSingle.Button.Go"/>
						</Button>
						</mba:otherwise>
						</mba:choose>
					</Panel>
					

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam/>
	
		</Panel>



</Viewcontainer>

