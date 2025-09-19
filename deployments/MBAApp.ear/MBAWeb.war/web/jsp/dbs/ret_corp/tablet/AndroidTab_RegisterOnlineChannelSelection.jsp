<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_RegisterOnlineChannelSelection" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              <Panel id="AndroidTab_Header" styleclass="Title_PNL_header" sepspacing="0" >                       
          	  <Image  imagesrc="fb_titlebar.png" umeenabled="false" styleclass="Title_IMG_titleBack" />
                         <Image imagesrc="logo.png" umeenabled="false" styleclass="Title_IMG_Logo" />
     </Panel>



		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
            <!-- Quick Links -->
        	<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>			
			<Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
		
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Label   halign="center" styleclass="Label_Middle">				
							Channel Selection
						</Label>

</Panel>

<Panel id="from" halign="center" layout="vertical" valign="middle" border="1" bordercolor="#000000" height="60%" width="50%">



			
<Panel id="from" styleclass="Table_Panel">

						<Label styleclass="SelfEnr_label_Question">Welcome! Your User ID is <mba:out name="USER_ID" object="cache"/></Label>

						
					</Panel>

<Panel id="from" styleclass="Table_Panel">

						<Label styleclass="SelfEnr_label_Question"><mba:out value="${CONFIRM_MPIN_MESSAGE}" /></Label>

						
					</Panel>
					
													
<Panel id="from" styleclass="Table_Panel">

						<Label styleclass="SelfEnr_label_Question">Please select the channels you want to Register</Label>

						
					</Panel>
					
					<Table id="miniStatementTable" styleclass="Table_selfEnroll" border="1" bordercolor="#000000"  vscrollable="true" showscrollbar="true" >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader">
				
				  <Input id="Rem_User_CheckBox" name="Rem_User_CheckBox" type="checkbox" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1"  />
				
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" fontsize="12sp">
					BankingChannel Name
				</Label>
				
			</tHeader>
 

			<mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 
			
			
			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48dp" valign="middle"  >
				 <Input id="Channal_List_CheckBox" name="Channal_List_CheckBox" type="checkbox" value="<mba:out value="${channal.getChannal_code()}" />"
				  checked="<mba:out value="${channal.getChannal_Selection_Status()}" />" styleclass="AcopminiStmt_LBL_TableLblChq"  />
				
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${channal.getChannal_Name()}" />
				</Label>
						
				
			</tRow>
			
				
		</mba:forEach>
			

		</Table>
			
					
					
						<Panel id="buttons"  layout="horizontal" styleclass="Transfers_Panel_Components"    sepspacing="24"   >
						<Button id="SkipButton" name="SkipButton" type="submit"  value="SkipButton" bgimagesrc="secondary_action_grey.png"
							styleclass="Button_rightGrey_TransferMain">
							Skip
						</Button>
						<Button id="ContinueButton" name="ContinueButton" type="submit" value="ContinueButton" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							Continue
						</Button>
					
				</Panel> 
				</Panel>
		

			</Panel>

		</Panel>
	</Panel>
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Panel>
</Viewcontainer>