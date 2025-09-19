<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_RegisterChannelSelection" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

     
		
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Label   halign="center" styleclass="Label_Middle">				
							<mba:message key="SelfEnroll.ChannelSelection"/>
						</Label>

</Panel>

<Panel id="from" halign="center" layout="vertical" valign="middle" border="1" bordercolor="#000000" height="60%" width="50%">



			
<Panel id="from" styleclass="Table_Panel">

						<Label styleclass="SelfEnr_label_Question"><mba:message key="SelfEnroll.Channel.welcomemsg"/>Your User ID is <mba:out name="USER_ID" object="cache"/></Label>

						
					</Panel>

<Panel id="from" styleclass="Table_Panel">
 <mba:choose>
                    <mba:when test="${BUILD_TYPE eq 'Pwd'}">
                    </mba:when>
                    <mba:otherwise>
					<Label styleclass="SelfEnr_label_Question"><mba:out value="${CONFIRM_MPIN_MESSAGE}" /></Label>
					
						                 	 
                    </mba:otherwise>
                    </mba:choose>	
						

						
					</Panel>
					
													
<Panel id="from" styleclass="Table_Panel">

						<Label styleclass="SelfEnr_label_Question"><mba:message key="SelfEnroll.msg"/></Label>

						
					</Panel>
					
					<Table id="miniStatementTable" styleclass="Table_selfEnroll" border="1" bordercolor="#000000"  vscrollable="true" showscrollbar="true" >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader">
				
				
				 <Input id="Rem_User_CheckBox" name="Rem_User_CheckBox" type="checkbox" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1"  />
				 
				
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" fontsize="12sp">
					<mba:message key="SelfEnroll.msg1"/>
				</Label>
				
			</tHeader>
 

			<mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 
			
				
			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48dp" valign="middle"  >
				 <Input id="Channal_List_CheckBox" name="Channal_List_CheckBox" type="checkbox" value="${channal.channal_code}"
				  checked="${channal.channal_Selection_Status}" styleclass="AcopminiStmt_LBL_TableLblChq"  />
				
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${channal.channal_Name}" />
				</Label>
						
				
			</tRow>
			
				
		</mba:forEach>
			

		</Table>
			
					
					
						<Panel id="buttons"  layout="horizontal" styleclass="Transfers_Panel_Components"   >
						<Button id="SkipButton" name="SkipButton" type="submit"  value="SkipButton" bgimagesrc="secondary_action_grey.png"
							 marginleft="10%" styleclass="Button_SelfEnroll">
							<mba:message key="Button.Skip"/>
						</Button>
						<Button id="ContinueButton" name="ContinueButton" type="submit" value="ContinueButton" 
							bgimagesrc="primary_action_blue.png"	marginleft="24dp"							
							 styleclass="Button_SelfEnroll">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					
				</Panel> 
				</Panel>
		
<Input type="text" name="CLICKED" id="CLICKED" value="LOGIN" hidden="1" /> 
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_RegisterChannelSelection" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
			

			</Panel>

		
</Viewcontainer>