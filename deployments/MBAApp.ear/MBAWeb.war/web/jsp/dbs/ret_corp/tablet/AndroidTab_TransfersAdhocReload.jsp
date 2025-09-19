<%@ include  file="CommonInclude.jsp" %>
<Viewcontainer  id="AndroidTab_TransfersAdhocReload"  layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<Panel  id="AcTransfer_PNL_Workflow"  layout="vertical"   vscrollable="true"   styleclass="RightMainPaneL_Style"> 
	
						
                     
     					<Panel  id="help"  styleclass="Transfers_Panel_Components_Help"> 
							<mba:Help/>
						</Panel>

		
						<Panel   id="bankPanel"   styleclass="Transfers_Panel_Components"> 
							<Label   styleclass="ACop_LBL_accDetleft"> <mba:message key="TransfersAdhoc.BeneficiaryBank"/></Label> 
								<Select   id="BankName"    name="BankName"   viewmode="picker"   styleclass="Transfers_Dropdown_TransferBig"> 
									<mba:forEach  items="${ValueObject10}"  var="bankDetailsArray"  varStatus="position"> 
										<Option value="<mba:out  value="${bankDetailsArray}"/>"
											<mba:if  test="${position.index==0}">
											selected="1"
											</mba:if> 
											> <mba:out  value="${bankDetailsArray}"/> </Option> 
									</mba:forEach> 
							</Select>	
						</Panel>
						
						<Panel  id="routingNumberPanel"   styleclass="Transfers_Panel_Components"> 
	
							<Label  styleclass="ACop_LBL_accDetleft"> 
	
								<mba:message key="TransfersAdhoc.BeneficiaryRoutingNo"/>
	
							</Label>
	
							<Input   id="Routing_Num"   name="Routing_Num"   type="text"   styleclass="BP_Text_right_Transfer"/> 
	
						</Panel>	
			
						<Panel   id="amountPanel"  styleclass="Transfers_Panel_Components"> 	
							<Label  styleclass="ACop_LBL_accDetleft"> 	
								<mba:message  key="TransferSingle.AmtLabel"/> 	
							</Label>	
							<Input  id="ENTRY_AMT"  name="ENTRY_AMT"  type="number"  styleclass="BP_Text_right_Transfer" />  
							
						</Panel> 	
								
						<Panel   id="crnPanel"   styleclass="Transfers_Panel_Components"> 	
							<Label styleclass="ACop_LBL_accDetleft"> 	
								<mba:message key="TransferSingle.CurrLabel"/> 	
						</Label> 	

						<Select  id="TXN_CRN"  name="TXN_CRN"  viewmode="picker"  styleclass="Transfers_Dropdown_TransferSmall"> 
							 <mba:forEach  items="${ValueObject4}"  var="cocd" >                 
				                <Option   value="<mba:out value="${cocd.code}"/>" 
				                	<mba:if  test="${cocd.defaultValue==true}"> 
										selected="1" 
									</mba:if>	 
				    	        > <mba:out  value="${cocd.code}"/> </Option> 
				        	</mba:forEach>   
						</Select>
					</Panel>
					
							
					<Panel  id="datePanel"   styleclass="Transfers_Panel_Components"> 
						<Label  styleclass="ACop_LBL_accDetleft"> 
							<mba:message  key="TransferSingle.DateLabel"/> 
						</Label>

						<Date   id="TXN_DATE"    name="TXN_DATE"   format="<mba:message key="MBTab_DateFormat"/>"   styleclass="BP_date_right_transfer"> 							
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>

					</Panel>
					
					<Panel  id="rmrksPanel"   styleclass="Transfers_Panel_Components"> 
						<Label  styleclass="ACop_LBL_accDetleft"> 
							<mba:message  key="TransferSingle.RemarksLabel"/>
						</Label>
						<Input   id="REMARKS"   name="REMARKS"   type="text"   styleclass="BP_Text_right_Transfer" /> 
					</Panel>
					
					<Panel  id="addBenPanel"   layout="horizontal"   sepspacing="0"    styleclass="Transfers_Panel_Components"> 
						<Input  id="ADD_BENEFICIARY"   name="ADD_BENEFICIARY"   value="Y"   type="checkbox"   styleclass="Chkbox_IMG"  /> 
						<Label styleclass="ACop_LBL_accDetleftAdhoc"  >
							<mba:message key="TransfersAdhoc.BeneficiaryAddtoList"/>
						</Label>
					</Panel>
				
					
						<Panel id="BEN_PNL_ConfirmationDetailsVia" styleclass="BEN_PNL_bgclor" >

						<Label id="BEN_LBL_ConfirmationDetailsVia" styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryHomeCont.ConfirmationDetailsVia"/></Label>

						

					</Panel>		

						

					

 				

 					<Panel id="BEN_PNL_Channel_Address" styleclass="TwoColumn_LBL_generic" >

						<Label id="BEN_LBL_Channel" styleclass="BEN_LBL_accDetleftBold"   ><mba:message key="BeneficiaryHomeCont.Channel"/></Label>

						<Label id="BEN_LBL_Address" styleclass="BEN_LBL_accDetrightBold"   ><mba:message key="BeneficiaryHomeCont.Address"/></Label>

					</Panel>

					

				

					

					<Panel id="BEN_PNL_NOTIFICATION_CHANNEL1" styleclass="TwoColumn_LBL_generic" >

					

						<Select id="NOTIFICATION_CHANNEL1" name="NOTIFICATION_CHANNEL1" styleclass="BENCont_INP_Select"  viewmode="picker">

							<Option selected="1" value="">Select</Option>

							<Option value="SMS">SMS</Option>

							<Option value="Email">Email</Option>

							<Option value="Fax">Fax</Option>

						</Select>

						<Input id="NOTIFICATION_ADDRESS1" name="NOTIFICATION_ADDRESS1" type="text"  placeholder="" styleclass="BL_INP_inputTop" />

					</Panel>

					

					<Panel id="BEN_PNL_NOTIFICATION_CHANNEL2" styleclass="TwoColumn_LBL_generic" >

					

							<Select id="NOTIFICATION_CHANNEL2" name="NOTIFICATION_CHANNEL2" styleclass="BENCont_INP_Select"  viewmode="picker">

								<Option selected="1" value="">Select</Option>

								<Option value="SMS">SMS</Option>

							<Option value="Email">Email</Option>

							<Option value="Fax">Fax</Option>

							</Select>

							<Input id="NOTIFICATION_ADDRESS2" name="NOTIFICATION_ADDRESS2" type="text"  placeholder="" styleclass="BL_INP_inputTop" />

					</Panel>

					

					<Panel id="BEN_PNL_NOTIFICATION_CHANNEL3" styleclass="TwoColumn_LBL_generic" >

					

						<Select id="NOTIFICATION_CHANNEL3" name="NOTIFICATION_CHANNEL3" styleclass="BENCont_INP_Select"  viewmode="picker">

							<Option selected="1" value="">Select</Option>

							<Option value="SMS">SMS</Option>

							<Option value="Email">Email</Option>

							<Option value="Fax">Fax</Option>

						</Select>

						<Input id="NOTIFICATION_ADDRESS3" name="NOTIFICATION_ADDRESS3" type="text"  placeholder="" styleclass="BL_INP_inputTop" />

						</Panel>

					

					<Panel id="BEN_PNL_NOTIFICATION_CHANNEL4" styleclass="TwoColumn_LBL_generic" >

					

						<Select id="NOTIFICATION_CHANNEL4" name="NOTIFICATION_CHANNEL4" styleclass="BENCont_INP_Select"  viewmode="picker">

							<Option selected="1" value="">Select</Option>

							<Option value="SMS">SMS</Option>

							<Option value="Email">Email</Option>

							<Option value="Fax">Fax</Option>

						</Select>

						<Input id="NOTIFICATION_ADDRESS4" name="NOTIFICATION_ADDRESS4" type="text"  placeholder="" styleclass="BL_INP_inputTop" />

					</Panel>

					

					<Panel id="BEN_PNL_NOTIFICATION_CHANNEL5" styleclass="TwoColumn_LBL_generic" >

					

						<Select id="NOTIFICATION_CHANNEL5" name="NOTIFICATION_CHANNEL5" styleclass="BENCont_INP_Select"  viewmode="picker">

							<Option selected="1" value="">Select</Option>

							<Option value="SMS">SMS</Option>

							<Option value="Email">Email</Option>

							<Option value="Fax">Fax</Option>

						</Select>

						<Input id="NOTIFICATION_ADDRESS5" name="NOTIFICATION_ADDRESS5" type="text"  placeholder="" styleclass="BL_INP_inputTop" />

					</Panel>

					

					<Panel id="BEN_PNL_NOTIFICATION_CHANNEL6" styleclass="TwoColumn_LBL_generic" >

					

						<Select id="NOTIFICATION_CHANNEL6" name="NOTIFICATION_CHANNEL6" styleclass="BENCont_INP_Select"  viewmode="picker">

							<Option selected="1" value="">Select</Option>

							<Option value="SMS">SMS</Option>

							<Option value="Email">Email</Option>

							<Option value="Fax">Fax</Option>

						</Select>

						<Input id="NOTIFICATION_ADDRESS6" name="NOTIFICATION_ADDRESS6" type="text"  placeholder="" styleclass="BL_INP_inputTop" />

					</Panel>

					

					<Panel id="line" styleclass="Transfers_Panel_Components">

			       		<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 

					</Panel> 

					
					<Panel   id="buttons"  styleclass="Transfers_Panel_Components"    sepspacing="0"    layout="horizontal">
						  <Button id="ModifySearch" name="ModifySearch" type="button" value="Login" bgimagesrc="secondary_action_grey.png"  styleclass="Button_rightGrey_TransferMain">
                                     	<mba:message key="ContactUs.ModifySearchLbl"/>
								<Events>
								<Event type="click" action="onbackkeypressed"/>
								</Events>
							</Button>
						<Button  id="ContinueTransactionRq"   name="ContinueTransactionRq"  type="submit"  value="Login"    bgimagesrc="primary_action_blue.png"   styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="TransfersAdhoc.BeneficiaryContinue"/>
						</Button>
					</Panel>
			<Input  type="text"   id="TXN_TYPE"   name="TXN_TYPE"   value="PMT"    hidden="1" />
			<Input  type="text"   id="DUMMY_TXN_TYPE"   name="DUMMY_TXN_TYPE"   value="PMT_TRANSFER"   hidden="1" />
			<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />

			<Input type="text" id="Beneficiary" name="Beneficiary" value="<mba:out name="Beneficiary" object="cache"/>" hidden="1" />

			<Input type="text" id="NETWORK_ID" name="NETWORK_ID" value="<mba:out name="NETWORK_ID" object="cache"/>" hidden="1" />

			<Input type="text" id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" value="<mba:out name="CREDIT_ACCOUNT" object="cache"/>" hidden="1" />
			<Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />
			<Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="ADHOCBENF" hidden="1" />


			<SessKey><mba:out  name="SESSION_KEY"  object="cache" /></SessKey>
				<mba:mbparam/>
	</Panel>

</Viewcontainer>