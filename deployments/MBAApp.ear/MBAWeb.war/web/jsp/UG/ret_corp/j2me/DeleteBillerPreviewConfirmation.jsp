<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<DeleteBillerPreviewConfirmation>
<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content><mba:out name="CURRENTPROFILELABEL" object="cache" /></Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp><mba:out object="cache" name="USERALIASNAME"/></CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Button</Type>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
			<mba:Help/>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Delete Biller</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>
      
      <helpPage>
      <Type>HiddenDisplay</Type>
      <Content>DeleteBillerPreviewConfirmation</Content>
     </helpPage>
      
      
      
      <Line>
		<Type>LineBreak</Type>
	</Line>

<mba:set var="regbillers" value="${cm.cache['BILLER_DET_PREV']}"></mba:set>

<BILL_ID>
	
	

	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Biller Name   :   </Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					 <Content><mba:out value="${regbillers.billerName}"/></Content>
					
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>

<Line>
		<Type>LineBreak</Type>
	</Line>
	
	
	<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Nick Name   :   </Content>
						<Style>FBret_disp11</Style>
					</Text>
				</List>
				<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
				<List>
					<Text>
						<Type>Display</Type>
						
						 <Content><mba:out value="${regbillers.billerNickName}"/></Content>
						
						<Style>FBret_disp22</Style>
					</Text>
				</List>
			</ComboList>
		</Combo3>

<Line>
		<Type>LineBreak</Type>
	</Line>
	



<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Biller Type   :   </Content>
						<Style>FBret_disp11</Style>
					</Text>
				</List>
				<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
				<List>
					<Text>
						<Type>Display</Type>
						 <mba:set var="billerType" value="${regbillers.regBillerType}"></mba:set>
						                                  <mba:forEach items="${ValueObject5}" var="cocd" > 
						                            <mba:choose> 
						                                            <mba:when test="${cocd.code eq billerType}"> 
						                                   <Content><mba:out value="${cocd.description}"/></Content> 
						                                                    </mba:when> 
						                                            </mba:choose> 
                                                    </mba:forEach> 
						
		              	 				
		 				<Style>FBret_disp22</Style>
					</Text>
				</List>
			</ComboList>
		</Combo3>

<Line>
		<Type>LineBreak</Type>
	</Line>
	


<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Subscription Id    :  </Content>
						<Style>FBret_disp11</Style>
					</Text>
				</List>
				<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
				<List>
					<Text>
						<Type>Display</Type>
						
						<Content><mba:out value="${regbillers.regBillerId}"/></Content>
						
						<Style>FBret_disp22</Style>
					</Text>
				</List>
			</ComboList>
		</Combo3>
	
	</BILL_ID>
	
		<Line>
		<Type>LineBreak</Type>
	</Line>
	
	
<Remarks>

            		<Type>Text</Type>

					<Title>Remarks</Title>

					<Value></Value>

					<Size>25</Size>

					<Rqd>True</Rqd> <!-- 1024 recon -->

					<Style>Bodytext</Style>

</Remarks>


<mba:authorization/>
	
	
				<SubmitBillerDeleteRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>SelectButton</Style>
				</SubmitBillerDeleteRq>
			
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>

</DeleteBillerPreviewConfirmation>