<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceRequestStatusDetail" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
				
				<Panel id="AcService_PNL_DetailContainer">
					<Panel id="AcService_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >
					</Panel>

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>
				
                    <Panel id="status" styleclass="Transfers_Panel_Components">
						<Label id="AcService_LBL_status" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.ServiceReqStat.StatusLbl"/>
						</Label>

						<Select id="RequestStatus" name="RequestStatus" placeholder="Select" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
							<Option selected="1" value="All">All</Option>
							<mba:out name="Status_tablet" object="cache"/>							
						</Select>
					</Panel>
					
					<Panel id="date" styleclass="Transfers_Panel_Components" sepspacing="0" >
						<Label id="AcService_LBL_date" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.ServiceReqStat.DateRangeLbl"/>	
						</Label>

					<Panel id="DateSmall" layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_View"> 

						<Date id="TXN_DATE_FROM" name="TXN_DATE_FROM" format="<mba:message key="MBTab_DateFormat"/>" placeholder="From" styleclass="Transfer_date_right_transfer">
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>

						<Date id="TXN_DATE_TO" name="TXN_DATE_TO" format="<mba:message key="MBTab_DateFormat"/>" placeholder="To" styleclass="Transfer_date_right_View">
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
						</Date>

					</Panel>

				</Panel>
				
				
				

				<Panel id="line" styleclass="Transfers_Panel_Components">
					<Image id="AcService_IMG_line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
				</Panel>


					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button" bgimagesrc="secondary_action_grey.png" value="Reset" anchor="AndroidTab_ServiceRequestStatusDetailURLRq" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="ServiceReq.ServiceReqStat.BtnReset"/>
						</Button>
						<Button id="SubmitRq" name="SubmitRq" type="submit" value="SubmitRq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="ServiceReq.ServiceReqStat.BtnEnqStatus"/>
						</Button>
					</Panel>
				<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
				<mba:mbparam/>
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceRequestStatusDetail" hidden="1" />
			</Panel>	
</Viewcontainer>