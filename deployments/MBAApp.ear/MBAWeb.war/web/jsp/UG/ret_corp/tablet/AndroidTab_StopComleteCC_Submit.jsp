<%@ include file="CommonInclude.jsp" %>



<Viewcontainer id="AndroidTab_StopComleteCC_Submit" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

 <!-- Right Panel bottom -->

				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">

						<Image imagesrc="fb_icon_question.png" umeenabled="false"

							styleclass="Transfers_Button_Help" />

					</Panel>

       			 	<Panel id="remarks" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">

							<mba:message key="ViewSinglePmtStop.Remarkslabel" />

						</Label>

						<Input id="Remarks" name="Remarks" type="text" size="25" styleclass="BP_Text_right_Transfer" />

					</Panel>

					<mba:authorization/>
 
        			   <Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24" layout="horizontal" >

						<Button id="modifySingle" name="modifySingle" type="button" value="Login"

							 bgimagesrc="secondary_action_grey.png"

							styleclass="Button_rightGrey_TransferMain">

							<mba:message key="ViewSinglePmtStop.Button.Modify" />

							<Events>

								<Event type="click" action="onbackkeypressed"/>

							</Events>

						</Button>

						<Button id="submitStopCompleteRecCCYes" name="submitStopCompleteRecTfYes" type="submit" value="Login"

							bgimagesrc="primary_action_blue.png"							

										 styleclass="Button_rightGrey_TransferMainRight">

							<mba:message key="ViewSinglePmtStop.Button.Submit" />

						</Button>

					</Panel>

	   <Input type="text" id="position" name="position" value="<mba:out name="position" object="cache"/>" hidden="1" /> 					
	
       <Input type="text" id="StopSelect" name="StopSelect" value="C" hidden="1" />
       
       <Input type="text" id="FrequencyType" name="FrequencyType" value="R" hidden="1" />
       
       <Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="STOPTRANSACTION" hidden="1" />
       
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam/>

	</Panel>

</Viewcontainer>