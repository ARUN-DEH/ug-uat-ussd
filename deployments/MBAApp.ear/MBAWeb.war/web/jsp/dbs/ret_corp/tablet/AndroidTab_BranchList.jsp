<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BranchList" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">


			


					

				
<Panel id="Locate_update_Flow" layout="vertical"  styleclass="Locate_Pnl_Search"
						sepspacing="0">


<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<Image imagesrc="fb_icon_question.png" umeenabled="false"
							styleclass="Transfers_Button_Help" />
					</Panel>
				



				

					
					<Panel id="Locate_main" layout="horizontal"  styleclass="Locate_Pnl_Search"
						sepspacing="0">

					

							



						<Map id="help" styleclass="Map_Pnl_Search" >
							<Poi>		
						<mba:forEach items="${ValueObject1}" var="atm" varStatus="index">
																		
								<Item id="Advisor1" latitude="${atm.MLatitude}" longitude="${atm.MLongitude}" >
									
										<Msg><mba:out value="${atm.MBankName}"/><mba:out value="${atm.MArea}"/><mba:out value="${atm.MCity}"/></Msg>
									</Item>
									
									</mba:forEach>
									</Poi>
									</Map> 
									










						<Panel id="ATMPanel" styleclass="Locate_Map_rightPanel" layout="vertical"
							sepspacing="0"   >
						
	

				
							 <Panel id="ATMlist" styleclass="Locate_rightmain_Panel1" layout="vertical"
								vscrollable="true" sepspacing="0" >

	<mba:set var="noOfBranches" value="0"></mba:set>
	<mba:forEach items="${ValueObject1}" var="branch" varStatus="index">
				<mba:set var="noOfBranches" value="${noOfBranches+1}"></mba:set>
				
		
								<Panel  styleclass="Locate_PNlright_label"
									sepspacing="0">
									
		
				
								<Button id="Branch_Detail" name="Branch_Detail" type="button" value="Login" anchor="AndroidTab_BranchViewDetails&amp;branch_code=${branch.MBranchCode}&amp;branch_position=${index.index}&amp;position=${index.index}"
										height="100%" width="100%" bgcolor="#ffffff">
									</Button>
							
									<Panel layout="vertical" 	sepspacing="0">
								
				
			
									 <Panel layout="horizontal" styleclass="Locate_PNlright_label1"
										sepspacing="0"> 

							
	
				
				
										<Label styleclass="Locate_right_label1"><mba:out value="${branch.MBankName}"/>
										</Label>

									</Panel>
									<Label styleclass="Locate_right_label2"><mba:out value="${branch.MArea}"/>,<mba:out value="${branch.MCity}"/></Label>
									<Label styleclass="Locate_right_label2"><mba:out value="${branch.MState}"/>,<mba:out value="${branch.MZipCode}"/>
									</Label>
</Panel>
									<Line id="Payment_LBL_submenu" styleclass="ACop_Locate_line" />
								</Panel>
								
								</mba:forEach>
								
		
								
								<mba:choose>
				<mba:when test="${noOfBranches eq 0}">
				
			<Panel  styleclass="Locate_PNlright_label"
									sepspacing="0">
									
										<Label styleclass="Locate_right_label1"><mba:message key="Locate.Msg1"/>
										</Label>
						
		</Panel>
								

		</mba:when>
				</mba:choose>

	
							

					</Panel>
			
</Panel>
		
	
</Panel>
</Panel>
<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_BranchList" hidden="1" />
<Input type="text" id="CLICKED" name="CLICKED" value="LOCATEUS" hidden="1" /> 
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>


</Viewcontainer>
