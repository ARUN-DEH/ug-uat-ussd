<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceRequestStatus" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              
		<%@ include file="AndroidTab_Header.jsp" %>   

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			<!-- Submenus -->
			<%@ include file="AndroidTab_ServiceSubmenu.jsp" %> 
			
                           
			<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
				<Panel id="AcService_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >
				</Panel>
			
				
				<Panel id="AcService_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>
				
                    <Panel id="status" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.ServiceReqStat.StatusLbl"/>							
						</Label>

						<Select id="RequestStatus" name="RequestStatus" placeholder="Select" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
							<Option selected="1" value="All">All</Option>
							<mba:out name="Status_tablet" object="cache"/>							
						</Select>
					</Panel>
					
					<Panel id="date" styleclass="Transfers_Panel_Components" sepspacing="0" >
						<Label styleclass="ACop_LBL_accDetleft">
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
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
				</Panel>

					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button" bgimagesrc="secondary_action_grey.png" value="Reset" anchor="AndroidTab_ServiceRequestStatusDetailURLRq" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="ServiceReq.ServiceReqStat.BtnReset"/>
						</Button>
						<Button id="SubmitRq" name="SubmitRq" type="submit" value="SubmitRq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="ServiceReq.ServiceReqStat.BtnEnqStatus"/>							
						</Button>
					</Panel>
			</Panel>
		</Panel>
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</Viewcontainer>