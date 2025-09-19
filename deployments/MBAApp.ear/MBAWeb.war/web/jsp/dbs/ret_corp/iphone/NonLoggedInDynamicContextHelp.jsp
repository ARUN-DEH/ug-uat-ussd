<%@ include file="CommonInclude.jsp" %>
<NonLoggedInDynamicContextHelp>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <LogoutButton>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </LogoutButton>
    
        
       
   <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    
        <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Help</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>

    
    <StatusHeader_GenericView border="1">
          <Type>Table</Type>
          <Style></Style>
          <Mode View="GenericView" X="0" Y="10" Width="320" Height="40"/>
          <Canvas>
              <Frame X="0" Y="10" Width="320" Height="40" Style=""/>
              <Column1>
                  <DashBoard_MainHeaderDisplay>
                      <Type>Display</Type>
                      <Content>${dynamichelp.pagehead}</Content>
                      <Style></Style>
                      <Frame X="8" Y="10" Width="300" Height="40" />
                  </DashBoard_MainHeaderDisplay>
              </Column1>
          </Canvas>
      </StatusHeader_GenericView>

<mba:forEach items="${dynamichelp.questionList}" var="helpList" >
<lb>

 		<Type>LineBreak</Type>

 		</lb>

 		<lb>

 		<Type>LineBreak</Type>

 		</lb>



<DisclaimerText>

	<Type>Display</Type>

	<Content>${helpList.name}</Content>

	<Style>10.2.1_TransactionList_HeaderLabel</Style>

</DisclaimerText>

<DisclaimerText>

	<Type>Display</Type>

	<Content>${helpList.value}</Content>

	<Style>10.2.1_TransactionList_HeaderLabel</Style>

</DisclaimerText>
 

</mba:forEach>
<lb>

 		<Type>LineBreak</Type>

 		</lb>

 		<lb>

 		<Type>LineBreak</Type>

 		</lb>
<DisclaimerText>

	<Type>Display</Type>

 			<Content>For Password, following rules have to be followed.</Content>

	<Style>10.2.1_TransactionList_HeaderLabel</Style>

</DisclaimerText>
 		<lb>

 		<Type>LineBreak</Type>

 		</lb>
<mba:forEach items="${dynamichelp.paramList}" var="paramList1" >
<lb>

 		<Type>LineBreak</Type>

 		</lb>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
		
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${paramList1.value}</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			<List>
						<mba:choose>
							<mba:when test="${paramList1.name eq 'L'}">
							
							<Text>
								<Type>Display</Type>
								<Content>LOWER</Content>
								<Style>FBret_disp11</Style>
							</Text>
						
							</mba:when>
							<mba:when test="${paramList1.name eq 'U'}">
							
							<Text>
								<Type>Display</Type>
								<Content>UPPER</Content>
								<Style>FBret_disp11</Style>
							</Text>
						
							</mba:when>
						<mba:otherwise>
							
							<Text>
								<Type>Display</Type>
								<Content>${paramList1.name}</Content>
								<Style>FBret_disp11</Style>
							</Text>
						
						</mba:otherwise>
						</mba:choose>
						
			</List>
				
		</ComboList>
	</Combo3>
	

</mba:forEach>
 <mba:mbparam />
   <StatusHeader_GenericView border="1">
          <Type>Table</Type>
          <Style></Style>
          <Mode View="GenericView" X="0" Y="900" Width="320" Height="50"/>
          <Canvas>
              <Frame X="0" Y="1400" Width="320" Height="50" Style=""/>
              <Column1>
                     <BackButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>FMB_OKButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                     <Frame X="130" Y="10" Width="60" Height="30" />
                    <Target Action="Back"><mba:out name="helpPage" object="cache"/></Target>
                </BackButton>
              </Column1>
              
          </Canvas>
      </StatusHeader_GenericView>
                
                <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
    </NonLoggedInDynamicContextHelp>