<%@ include file="CommonInclude.jsp" %>
<ContextHelp>
    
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
        <Content>${help.pagehead}</Content>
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
                      <Content>${help.pagehead}</Content>
        <Style></Style>
                      <Frame X="8" Y="10" Width="300" Height="40" />
                  </DashBoard_MainHeaderDisplay>
              </Column1>
          </Canvas>
      </StatusHeader_GenericView>

<mba:forEach items="${help.questionList}" var="helpList" >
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

	<lb>

 		<Type>LineBreak</Type>

 		</lb>
<DisclaimerText>

	<Type>Display</Type>

	<Content>${helpList.value}</Content>

	<Style>10.2.1_TransactionList_HeaderLabel</Style>

</DisclaimerText>
	<lb>

 		<Type>LineBreak</Type>

 		</lb>


</mba:forEach>
  <mba:mbparam />
   <StatusHeader_GenericView border="1">
          <Type>Table</Type>
          <Style></Style>
          <Mode View="GenericView" X="0" Y="60" Width="320" Height="140"/>
          <Canvas>
              <Frame X="0" Y="60" Width="320" Height="140" Style=""/>
              <Column1>
                     <__BACK__>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                     <Frame X="130" Y="105" Width="60" Height="27" />
                    <Target Action="Back"></Target>
                </__BACK__>
              </Column1>
              
          </Canvas>
      </StatusHeader_GenericView>
                
                <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
    </ContextHelp>