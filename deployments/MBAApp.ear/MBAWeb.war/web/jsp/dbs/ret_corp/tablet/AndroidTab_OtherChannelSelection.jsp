<%@ include file="CommonInclude.jsp" %>


<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_OtherChannelSelection" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
		<%@ include file="AndroidTab_Header.jsp" %>    

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			<!-- Submenus -->
			<%@ include file="AndroidTab_MoreSubMenu.jsp" %>
			 	
			<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

<!-- main Heading -->

			<Panel styleclass="VAS_PNL_bgclor" layout="horizontal" >
			  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="More.ChannelSelections.SubTitle"/></Label>
			</Panel>	
			
		<!-- Main body -->
				
					<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

		
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>



<!-- main Heading -->
					
		
		<!-- Main body -->
		<Panel id="AcOpdet_PNL_DATE" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
			<Label id="AcOpdet_LBL_DATERANGE" styleclass="AcDem_LBL_HoldISINleft_Selfenrollheader"  >
				<mba:message key="More.ChannelSelections.select"/>
			</Label>
		</Panel>
		
		<Table id="miniStatementTable" styleclass="Channel_List">
				<tHeader styleclass="AcopminiStmt_TBL_tHeader">
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
					</Label>
			
<!-- 					<Input id="Rem_User_CheckBox" name="Rem_User_CheckBox"
						type="checkbox" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" />
 -->
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="SelfEnroll.msg1" />
					</Label>
				</tHeader>
			
				<mba:forEach items="${CHANNAL_ARRAY}" var="channel"
					varStatus="counter">
					<tRow styleclass="AcopminiStmt_TBL_tRow1" rowheight="35dp"
						valign="middle">
						<mba:choose> 
				            <mba:when test="${channel.channal_code eq 'G'}">
								<Input id="MyData" name="MyData" type="checkbox"
									value="${channel.channal_code}" checked="1"
									styleclass="AcopminiStmt_LBL_TableLblChq" />
							</mba:when>
							<mba:otherwise> 
								<Input id="MyData" name="MyData" type="checkbox"
									value="${channel.channal_code}" checked="${channel.channal_Selection_Status}"
									styleclass="AcopminiStmt_LBL_TableLblChq" />
							</mba:otherwise> 
						</mba:choose> 
				
						<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew">
							<mba:out value="${channel.channal_Name}" />
						</Label>
					</tRow>
				</mba:forEach>
			</Table>
			
					

			<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="Payment_IMG_Page_seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
			</Panel>

					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Cancel" name="Cancel" type="button"  value="Login" anchor="AndroidTab_SelfAuditDateEnquiry" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							<mba:message key="More.SelfEnrollment.Button.Cancel"/>
						</Button>
						
						<Button id="OtherChannelSubmit" name="OtherChannelSubmit" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					</Panel>

			</Panel>
		</Panel>
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
</Viewcontainer>