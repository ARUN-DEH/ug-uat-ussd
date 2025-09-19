<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ServiceCreditCardApply" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
			<%@include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
		                  
		<%@include file="AndroidTab_QuickLinks.jsp" %>
			
			<!-- Submenus -->
			<%@ include file="AndroidTab_ServiceSubmenu.jsp" %> 
				
			<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
				<!-- Button Panel -->
				<%@ include file="AndroidTab_ServiceCreditCardButtonPanel.jsp" %> 
				
				<!-- Right Panel bottom -->
				<Panel id="AcService_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
						<Label id="lblApply" styleclass="ACop_LBL_ServiceHeading">
							<mba:message key="ServiceReq.CCApplyCard.LBLApply"/>							
						</Label>
					</Panel>				
					
					<Panel id="Name" styleclass="Transfers_Panel_Components">
						<Label id="lblName" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCApplyCard.LBLName"/>						
						</Label>
						<Input id="NAME" name="NAME" type="text" size="<mba:out name="NAME_SIZE" object="cache" />" 
						value="<mba:out name="USER_NAME" object="cache" />" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="MailAddr" styleclass="Transfers_Panel_Components">
						<Label id="lblMailAddr" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCApplyCard.LBLMailingAdd"/>						
						</Label>
						<Input id="MADDR" name="MADDR" type="text"  styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="DOBPNL"  styleclass="Transfers_Panel_Components" sepspacing="0">
						<Label id="lblDOB" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCApplyCard.LBLDOB"/>						
						</Label>
						
						<Date id="DOB" name="DOB" format="<mba:message key="MBTab_DateFormat"/>" placeholder="DOB" styleclass="BP_date_right_transfer">		
						</Date>
						
					</Panel>
				
				
				<Panel id="Income" styleclass="Transfers_Panel_Components">
						<Label id="lblIncome" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCApplyCard.LBLIncomeperMonth"/>							
						</Label>

						<Select id= "INCOME" name="INCOME" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig" placeholder="Select">
							<mba:forEach items="${ValueObject5}" var="income">
		                		<Option value="<mba:out value="${income.description}" />|<mba:out value="${income.code}" />"> 		    	
		    	            	<mba:out value="${income.description}" /></Option>
	        	    		</mba:forEach>  
						</Select>
					</Panel>
			
			<Panel id="Occupation" styleclass="Transfers_Panel_Components">
						<Label id="lblOccupation"  styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCApplyCard.LBLOccupation"/>							
						</Label>		
						<Select id="OCCUPATION" name="OCCUPATION" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig" placeholder="Select">
							<mba:forEach items="${ValueObject6}" var="occup">		                		
		                		<Option value="<mba:out value="${occup.description}" />|<mba:out value="${occup.code}" />"> 
		    	            	<mba:out value="${occup.description}" /></Option>
	        	    		</mba:forEach>  
						</Select>	
					</Panel>
			
					<Panel id="CardType" styleclass="Transfers_Panel_Components">
						<Label id="lblCardType" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCApplyCard.LBLTypeofCard"/>							
						</Label>
						<Select id="CARDTYPE" name="CARDTYPE" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig" placeholder="Select">
							<mba:forEach items="${ValueObject7}" var="ctype">		                		
		                		<Option value="<mba:out value="${ctype.description}" />| <mba:out value="${ctype.code}" />"> 
		    	            	<mba:out value="${ctype.description}" /></Option>
	        	    		</mba:forEach>  
						</Select>								
					</Panel>
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="resetLoanApply" type="button" name="resetLoanApply" bgimagesrc="secondary_action_grey.png" value="Login"
							anchor="AndroidTab_ServiceCreditCardApply" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="ServiceReq.ServiceStatReq.BtnReset"/>
						</Button>
						<Button id="Confirm" type="submit" name="Confirm" value="Confirm" bgimagesrc="primary_action_blue.png"
							anchor="AndroidTab_ServiceCreditCardApplyContinue" 
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="ServiceReq.ServiceStatReq.BtnContinue"/>
						</Button>
					</Panel>
				</Panel>
			</Panel>
		</Panel>		
	</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>
