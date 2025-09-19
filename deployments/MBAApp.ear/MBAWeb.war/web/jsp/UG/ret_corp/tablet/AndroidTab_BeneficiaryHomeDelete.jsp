<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryHomeDelete" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcOpdet_PNL_Workflow" >
				
			<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
				<mba:Help/>	
			</Panel>
			
						
			<Panel id="BNF_PNL_Remarks" styleclass="AcDem_PNL_HoldcompanyLONG" layout="horizontal"  sepspacing="0" >
		
				<Label id="BNF_LBL_Remarks" styleclass="AcDem_LBL_HoldISINleft"  ><mba:message key="AndroidTab_BeneficiaryHomeDelete.Remarks"/></Label>
				<Input id="REMARKS" name="REMARKS" type="textarea" styleclass="AcDem_INP_DHoldCompLONG"   />
			
			</Panel>
			
			<Panel id="line" styleclass="Transfers_Panel_Components">
                                    
             	c id="IMG_page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />

             </Panel>
			
			<mba:authorization/>
				
			
			
			<Panel id="line" styleclass="Transfers_Panel_Components">
                                    
             	<Image id="IMG_page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />

             </Panel>
             
             <Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="CancelRq" name="CancelRq" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_ManageBeneHome" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="AndroidTab_BeneficiaryHomeDelete.Button.Cancel"/>
						</Button>
						
						<Button id="TransRq" name="TransRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="BeneficiaryHomeAddSubmit.Button.Submit"/>
						</Button>
					
			</Panel>
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>		
	</Panel>

</Viewcontainer>
