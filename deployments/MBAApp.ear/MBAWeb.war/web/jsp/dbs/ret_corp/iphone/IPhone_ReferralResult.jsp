<%@ include file="CommonInclude.jsp"%>
<IPhone_ReferAFriend>
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style>PageTypeAlert</Style>
    </NavigationHeader> 
    
    <!-- Fix for 682296. Changing alert tag to handle the alert on client side -->
        <ReferAlert>
                <Type>Dialog</Type> 
                <Title></Title>
                <Style></Style>  
                <Message>
                    <Type>Display</Type>
                    <Content>
                    ${requestScope['UI_CACHE_MANAGER'].cache['result']}</Content>
                    <Style>dialogText</Style>
                </Message>
                
                <ButtonTag>
                    <Type>Button</Type> 
                    <DisplayType>DialogButton</DisplayType> 
                    <Value>Ok</Value>
                    <Target Action="Back"></Target>
                </ButtonTag>
            </ReferAlert>
            <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
</IPhone_ReferAFriend>