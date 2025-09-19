<%@ include file="CommonInclude.jsp" %>
<DeleteBeneficiaryRq>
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
					<BtnValue></BtnValue>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Manage Beneficiary</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
<mba:Help/>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>
<mba:set var="benfDetail" value="${ValueObject3}"/>	
	<Combo2>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Name</Content>
					<Style>BodytextCol1</Style>
					 <BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
			<!-- <List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
					</Value>
				</Space1>
			</List> -->
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="NAME_BNF" object="cache" /></Content>
					<Style>BodytextCol2</Style>
					 <BlockStyle>SCBodytextCol2</BlockStyle>
				</Text>
			</List>
		</ComboList>
	</Combo2>
	
	<Combo3>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Nick Name :</Content>
					<Style>BodytextCol1</Style>
					 <BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
			<!-- <List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
					</Value>
				</Space1>
			</List> -->
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_NICK_NAME" object="cache" /></Content>
					<Style>BodytextCol2</Style>
					 <BlockStyle>SCBodytextCol2</BlockStyle>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	
	<Combo4>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Entity Type</Content>
					<Style>BodytextCol1</Style>
					 <BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
			<!-- <List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
					</Value>
				</Space1>
			</List> -->
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_ENTITY_TYPE" object="cache" /></Content>
					<Style>BodytextCol2</Style>
					 <BlockStyle>SCBodytextCol2</BlockStyle>
				</Text>
			</List>
		</ComboList>
	</Combo4>
	
	<Combo5>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account Number</Content>
					<Style>BodytextCol1</Style>
					 <BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
			<!-- <List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
					</Value>
				</Space1>
			</List> -->
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${benfDetail.benfAccountNo}" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>
					 <BlockStyle>SCBodytextCol2</BlockStyle>
				</Text>
			</List>
		</ComboList>
	</Combo5>
	
	<Combo6>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>BankName </Content>
					<Style>BodytextCol1</Style>
					 <BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
			<!-- <List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
					</Value>
				</Space1>
			</List> -->
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_BANK_NAME" object="cache" /></Content>
					<Style>BodytextCol2</Style>
					 <BlockStyle>SCBodytextCol2</BlockStyle>
				</Text>
			</List>
		</ComboList>
	</Combo6>	

	<Combo7>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Branch </Content>
					<Style>BodytextCol1</Style>
					 <BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
			<!-- <List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
					</Value>
				</Space1>
			</List> -->
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_OTHERBANK_BRANCH" object="cache" /></Content>
					<Style>BodytextCol2</Style>
					 <BlockStyle>SCBodytextCol2</BlockStyle>
				</Text>
			</List>
		</ComboList>
	</Combo7>

<mba:forEach items="${ValueObject8}" var="notificationDetails" varStatus="rowCounter">
	<BenfDetails1>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${notificationDetails.notificationChannel}</Content>
					<Style>BodytextCol1</Style>
					 <BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
			<!-- <List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
					</Value>
				</Space1>
			</List> -->
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${notificationDetails.notificationAddress}</Content>
					<Style>BodytextCol2</Style>
					 <BlockStyle>SCBodytextCol2</BlockStyle>
				</Text>
			</List>
		</ComboList>
	</BenfDetails1>
	</mba:forEach>
	<Remarks>
		<Type>Text</Type>
		<Title>Remarks </Title>
		<Size>16</Size>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
	</Remarks>

	<mba:authorization/>

	<TransRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</TransRq>
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>DeleteBeneficiaryPreview</Content>
     </helpPage>				
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</DeleteBeneficiaryRq>
