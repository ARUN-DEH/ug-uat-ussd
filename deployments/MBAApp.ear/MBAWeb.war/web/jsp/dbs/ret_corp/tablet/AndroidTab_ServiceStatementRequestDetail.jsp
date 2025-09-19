<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceStatementRequestDetail" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

       <Panel id="AcService_PNL_DetailContainer" >
       	<Panel id="AcService_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >
				</Panel>

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="Acc_number" styleclass="Transfers_Panel_Components">
						<Label id="AcService_LBL_Acc_number" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.ServiceStatReq.AccNbrLbl"/>
						</Label>
						<Select id="AccountID" name="AccountID" viewmode="picker" placeholder="Select" styleclass="Transfers_Dropdown_TransferBig">
							<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
		                		<mba:set var="account"><mbaParams:value key="FromAccount"/></mba:set>
		                		<Option value="<mba:out value="${position.index}"/>"> 
		    	            	<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>
	        	    		</mba:forEach>  
						</Select>
					</Panel>

					<Panel id="frequency" styleclass="Transfers_Panel_Components">
						<Label id="AcService_LBL_frequency" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.ServiceStatReq.FreqLbl"/>
						</Label>

						<Select id="StatementFreq" name="StatementFreq" viewmode="picker" placeholder="Select" styleclass="Transfers_Dropdown_TransferBig">
							<mba:out name="statementfrequency_tablet" object="cache"/>
						</Select>
					</Panel>

					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label id="AcService_LBL_date" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.ServiceStatReq.StmtDateLbl"/>
						</Label>

						<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">						
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>
					</Panel>


					<Panel id="DispatchMode" styleclass="Transfers_Panel_Components">
						<Label id="AcService_LBL_dispatch" styleclass="ACop_LBL_accDetleft">
						<mba:message key="ServiceReq.ServiceStatReq.DispModeLbl"/>
						</Label>

						<Select id="Dispatch" name="Dispatch" viewmode="picker" placeholder="Select" styleclass="Transfers_Dropdown_TransferBig">
							<mba:out name="dispatchmode_tablet" object="cache"/>
						</Select>
					</Panel>
					
					<Panel id="email" styleclass="Transfers_Panel_Components">
						<Label id="AcService_LBL_email" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.ServiceStatReq.EmailLbl"/>
						</Label>
						<Input id="Email" name="Email" type="text" placeholder="Enter the email ID" size="25" styleclass="BP_Text_right_Transfer" />
					</Panel>
				
			<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
				
				<Button id="ButtonCancel" name="ButtonCancel" type="button" bgimagesrc="secondary_action_grey.png" value="ButtonCancel" anchor="AndroidTab_ServiceStatementRequestDetailURLRq" styleclass="Button_rightGrey_TransferMain">
					<mba:message key="ServiceReq.ServiceStatReq.BtnReset"/>
				</Button>
				
				<Button id="SubmitOnlineRq" name="SubmitOnlineRq" type="submit" value="SubmitOnlineRq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="ServiceReq.ServiceStatReq.BtnContinue"/>
				</Button>
			</Panel>
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
			<mba:mbparam/>
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceStatementRequestDetail" hidden="1" />
		</Panel>		
	
	
</Viewcontainer>