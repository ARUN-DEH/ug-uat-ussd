<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_TransfersBeneficiaryRecurringNotificationDetails" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">



	<Panel id="AcTransfer_PNL_Workflow" >





		<Panel id="help" styleclass="Transfers_Panel_Components_Help">

		<mba:Help/>

				styleclass="Transfers_Button_Help" />

		</Panel>



					<Panel styleclass="BEN_PNL_bgclor" >

						<Label styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryHomeAdd.ConfirmationDetailsVia"/></Label>

						

					</Panel>	

					


				<Panel id="BEN_PNL_Channel_Address" styleclass="TwoColumn_LBL_generic" >

						<Label id="BEN_LBL_Channel" styleclass="BEN_LBL_accDetleftBold"   ><mba:message key="BeneficiaryHomeCont.Channel"/></Label>

						<Label id="BEN_LBL_Address" styleclass="BEN_LBL_accDetrightBold"   ><mba:message key="BeneficiaryHomeCont.Address"/></Label>

					</Panel>


				<Panel id="combo" styleclass="Transfers_Panel_Components">
					<Select id="NOTIFICATION_CHANNEL1" name="NOTIFICATION_CHANNEL1" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall_Adhoc">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
  
  						<Input id="NOTIFICATION_ADDRESS1" name="NOTIFICATION_ADDRESS1" type="text" styleclass="BP_Text_right_TransferSmall" />
  					</Panel>
  					
  					<Panel id="combo" styleclass="Transfers_Panel_Components">
					<Select id="NOTIFICATION_CHANNEL2" name="NOTIFICATION_CHANNEL2" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall_Adhoc">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
  
  							<Input id="NOTIFICATION_ADDRESS2" name="NOTIFICATION_ADDRESS2" type="text" styleclass="BP_Text_right_TransferSmall" />
  					</Panel>
  					
  					<Panel id="combo" styleclass="Transfers_Panel_Components">
					<Select id="NOTIFICATION_CHANNEL3" name="NOTIFICATION_CHANNEL3" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall_Adhoc">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
  
  							<Input id="NOTIFICATION_ADDRESS3" name="NOTIFICATION_ADDRESS3" type="text" styleclass="BP_Text_right_TransferSmall" />
  					</Panel>
  					
  					<Panel id="combo" styleclass="Transfers_Panel_Components">
					<Select id="NOTIFICATION_CHANNEL4" name="NOTIFICATION_CHANNEL4" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall_Adhoc">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
  
  							<Input id="NOTIFICATION_ADDRESS4" name="NOTIFICATION_ADDRESS4" type="text" styleclass="BP_Text_right_TransferSmall" />
  					</Panel>
  					
  					<Panel id="combo" styleclass="Transfers_Panel_Components">
					<Select id="NOTIFICATION_CHANNEL5" name="NOTIFICATION_CHANNEL5" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall_Adhoc">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
  
  							<Input id="NOTIFICATION_ADDRESS5" name="NOTIFICATION_ADDRESS5" type="text" styleclass="BP_Text_right_TransferSmall" />
  					</Panel>
  					
  					<Panel id="combo" styleclass="Transfers_Panel_Components">
					<Select id="NOTIFICATION_CHANNEL6" name="NOTIFICATION_CHANNEL6" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall_Adhoc">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
  
  							<Input id="NOTIFICATION_ADDRESS6" name="NOTIFICATION_ADDRESS6" type="text" styleclass="BP_Text_right_TransferSmall" />
  					</Panel>
					




		

		

		



		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24"

			layout="horizontal" >

			<Button id="modifySingle" name="modifySingle" type="button" value="Login"

				 bgimagesrc="secondary_action_grey.png"

				styleclass="Button_rightGrey_TransferMain">

				<mba:message key="TransferSingle.Button.Modify"/>

				<Events>

					<Event type="click" action="onbackkeypressed"/>

				</Events>

				

			</Button>

			<Button id="TransferRqRec" name="TransferRqRec" type="submit" value="Login"

				 bgimagesrc="primary_action_blue.png"

				styleclass="Button_rightGrey_TransferMainRight">

				<mba:message key="TransferSingle.Button.Submit"/>

			</Button>

			

			

			<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />

			<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />

			<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />

			<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />

			<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NETWORK_ID" name="NETWORK_ID" value="<mba:out name="NETWORK_ID" object="cache"/>" hidden="1" />
			
			<Input type="text" id="REC_FREQ" name="REC_FREQ" value="<mba:out name="REC_FREQ" object="cache"/>" hidden="1" />
			
			<Input type="number" id="REC_NDAYS" name="REC_NDAYS" value="<mba:out name="REC_NDAYS" object="cache"/>" hidden="1" />
			
			<Input type="text" id="REC_INSTLMNT" name="REC_INSTLMNT" value="<mba:out name="REC_INSTLMNT" object="cache"/>" hidden="1" />
			
			<Input type="text" id="HOL_CRIT" name="HOL_CRIT" value="<mba:out name="HOL_CRIT" object="cache"/>" hidden="1" />
			<Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />
			<Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="<mba:out name="MB_TXN_TYPE" object="cache"/>" hidden="1" />
			

		</Panel>

	</Panel>

<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam />

</Viewcontainer>

